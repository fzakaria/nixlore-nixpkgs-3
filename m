From: "_" <a@b.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/open-with: init
Date: Sun, 17 May 2020 16:39:04 +0000
Message-ID: <88025.patch.7d90cc35375f@nixpkgs.nixlore.dev>
In-Reply-To: <88025@nixpkgs.nixlore.dev>
References: <88025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88025/commits/7d90cc35375f8689e7b4004361822e792371a74f
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/open-with/modifier.py  |  59 +++++
 .../modules/programs/open-with/open-with.nix  | 215 ++++++++++++++++++
 2 files changed, 274 insertions(+)
 create mode 100644 nixos/modules/programs/open-with/modifier.py
 create mode 100644 nixos/modules/programs/open-with/open-with.nix

diff --git a/nixos/modules/programs/open-with/modifier.py b/nixos/modules/programs/open-with/modifier.py
new file mode 100644
index 000000000000..794964b97467
--- /dev/null
+++ b/nixos/modules/programs/open-with/modifier.py
@@ -0,0 +1,59 @@
+import sys;
+
+initialAssociationFileName = sys.argv[ 1 ]
+finalAssociationFileName   = sys.argv[ 2 ]
+
+iaf = open( initialAssociationFileName, 'r' ) ;
+initialAssociations = iaf.readlines()
+iaf.close();
+
+finalAssociations = []
+
+finalAssociations.append( initialAssociations[ 0 ] )
+
+customAssociationKeys = list( customAssociations.keys() )
+customAssociationKeys.sort()
+
+customAssociationIndex = 0;
+
+customMime = customAssociationKeys[ customAssociationIndex ] 
+# import pdb; pdb.set_trace()
+
+for i in range( 1, len( initialAssociations ) ):
+    initial = initialAssociations[ i ].split( "=" )
+    mimetype = initial[0]
+    association = initial[1]
+
+    while( customMime < mimetype ):
+
+        finalAssociations.append( 
+                customMime + "=" + customAssociations[ customMime ] + ";" 
+        )
+
+        customAssociationIndex += 1 
+        if customAssociationIndex == len( customAssociations ) : 
+            break
+        else:
+            customMime = customAssociationKeys[ customAssociationIndex ] 
+
+    if( customMime == mimetype ):
+        finalAssociations.append(
+                mimetype + "=" + customAssociations[ customMime ] + ";" + association 
+        )
+        customAssociationIndex += 1 
+        customMime = customAssociationKeys[ customAssociationIndex ] 
+    else:
+        finalAssociations.append( initialAssociations[ i ] )
+
+while customAssociationIndex < len( customAssociationKeys ):
+    customMime = customAssociationKeys[ customAssociationIndex ] 
+    finalAssociations.append( 
+            customMime + "=" + customAssociations[ customMime ] + ";" 
+    )
+    customAssociationIndex += 1 
+
+with open( finalAssociationFileName, 'w') as finalAssociationsFile:
+    for i in range( 0, len( finalAssociations ) ):
+        finalAssociationsFile.write( finalAssociations[ i ]  )
+
+
diff --git a/nixos/modules/programs/open-with/open-with.nix b/nixos/modules/programs/open-with/open-with.nix
new file mode 100644
index 000000000000..10199f1eb915
--- /dev/null
+++ b/nixos/modules/programs/open-with/open-with.nix
@@ -0,0 +1,215 @@
+{ config, lib, utils, pkgs, ... }:
+with lib;
+
+let
+  cfg = config.programs.defaults;
+# This module defines an option to set 
+# default programs and "Open with" associations.
+
+# Why? No proper association. Inkspace pdf, dir vscode
+# No proper order
+# Home directory two of the most popular program mimeopen and xdg-open use differn
+
+# [~/XDG/下载]
+# $mimeopen -a resume.pdf                                                                                                      
+# Please choose an application
+# 
+# 	1) Foxit Reader  (FoxitReader)
+# 	2) Inkscape  (inkscape)
+# 	3) Document Viewer  (org.gnome.Evince)
+# 	4) pqiv  (pqiv)
+# 	5) TeXworks  (texworks)
+# 	6) Zathura  (org.pwmt.zathura)
+# 
+# use application #^C
+# $xdg-open resume.pdf                                                                                                         
+# 
+# (zathura:9334): Gtk-WARNING **: 19:57:30.912: GModule (/nix/store/pbfflw3gldyxfqx3s1kddvh49anzqvbm-fcitx-with-plugins-4.2.9.6/lib/gtk-3.0/3.0.0/immodules/im-fcitx.so) initialization check failed: GLib version too old (micro mismatch)
+# 
+# (zathura:9334): Gtk-WARNING **: 19:57:30.912: Loading IM context type 'fcitx' failed
+
+	singleEntryType = types.either types.str types.package;
+
+
+  doesEndInDesktop = 
+	  filePath: 
+	  (
+		  ( 
+			  builtins.substring  
+				  ( 
+					  builtins.stringLength filePath  - 8
+				  ) 
+				  ( 
+					  builtins.stringLength filePath - 1
+				  ) 
+				  filePath  
+		  ) 
+		  == 
+			  ".desktop"
+	)
+  ;
+
+  singleToList = 
+	  val:  
+		  if ( builtins.typeOf val != "list" ) 
+		  then 
+			  [ val ] 
+		  else 
+			  val 
+  ;
+  
+	mapAttrValues = 
+		f: set: 
+			builtins.listToAttrs (
+				 map 
+					 (
+						 attr: 
+						 { 
+							 name = attr; 
+							 value = f set.${attr};
+						 }
+					 )
+					 ( builtins.attrNames set ) 
+			 )
+	;
+
+	getSingleDesktopFileFromPackage = pkg: 
+	(
+		builtins.elemAt
+			( 
+				builtins.filter 
+					doesEndInDesktop
+					( 
+						builtins.attrNames( 
+							builtins.readDir "${pkg}/share/applications"
+						)
+					) 
+			) 
+			0
+	)
+	;
+
+	desktopFileNameFromPath = path:
+		(
+			let 
+				nodes = builtins.split "/" path;
+			in
+				builtins.elemAt nodes ( ( builtins.length nodes ) - 1 )
+		)
+	;
+	
+	
+	# list of mixed type, string and package
+	packageFilter = launcherAttrOfList: 
+		builtins.filter
+			(
+				p: ( builtins.typeOf p ) != "string"
+			)
+			( 
+				builtins.concatLists
+				( 
+					builtins.attrValues launcherAttrOfList 
+				)
+			)
+	;
+
+	mixedListToDesktopFileList = mixedList:
+		builtins.map
+			(
+				entry: 
+				(
+					if( builtins.typeOf entry == "string" )
+					then
+						desktopFileNameFromPath entry
+					else
+						( getSingleDesktopFileFromPackage entry )
+				)
+			)
+			mixedList
+	;
+
+	defaultLaunchers = cfg.defaults;
+	defaultLaunchersAttrOfList = 
+		mapAttrValues 
+			singleToList
+			defaultLaunchers 
+	;
+
+	allDirectPackages = packageFilter defaultLaunchersAttrOfList;
+
+	allCustomAssociations = mapAttrValues
+		(
+			mixedList: 
+				builtins.concatStringsSep
+					";"
+					( mixedListToDesktopFileList mixedList )
+		)
+		defaultLaunchersAttrOfList 
+	;
+
+
+	mimeInfoCacheModifierScript  = 
+		let
+			scriptHeader = "customAssociations={}\n";
+
+			dictionaryPopulationCode =
+				builtins.concatStringsSep
+					";\n"
+					( 
+						builtins.map
+							(
+								key: ''customAssociations["${key}"]="${allCustomAssociations.${key}}"''
+							)
+							( builtins.attrNames allCustomAssociations ) 
+					)
+			;
+
+			logic = builtins.readFile( ./modifier.py );
+		in
+		( 
+			pkgs.writeScript
+				"mimeInfoCacheModifier"
+				(	
+					scriptHeader + 	dictionaryPopulationCode + "\n" + logic
+				)
+		)
+
+	;
+
+in
+{
+	options.programs.defaults = {
+		defaults =
+			mkOption {
+				default = {};
+				example = { 
+					"application/pdf" = [ pkgs.zathura "${pkgs.evince}/share/applications/org.gnome.Evince.desktop" ];
+					"inode/directory" = [ "${pkgs.spaceFM}/share/applications/spacefm.desktop" pkgs.ranger pkgs.vifm ];
+					"video/mp4" = pkgs.vifm;
+				} ;
+				description = ''
+					Set that defines default launcher programs. Attribute name is the mimetype, 
+					and attribute values 
+					A set where mimetypes are keys and an array of .desktop files, or packages
+					are the values which would be used to open that file by default. 
+				'';
+
+
+				type = types.attrsOf (
+					types.either 
+						singleEntryType
+						( types.listOf singleEntryType )
+				) ;
+			};
+	};
+
+	config = {
+		environment.systemPackages = 
+			allDirectPackages
+		;
+
+		environment.extraSetup = ''
+			${pkgs.python3}/bin/python ${mimeInfoCacheModifierScript} $out/share/applications/mimeinfo.cache $out/share/applications/mimeinfo.cache
+		'';
+	};
+}
