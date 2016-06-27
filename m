From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] xcbuild: Update toolchain
Date: Mon, 27 Jun 2016 01:44:13 +0000
Message-ID: <16540.patch.ebf963ac6cf7@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540/commits/ebf963ac6cf7b5661cbca21631787211f2bc828f
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rework spec files.
- Add more tool specs.
- Add ctags.
---
 pkgs/development/tools/xcbuild/developer.nix | 145 ++++-
 pkgs/development/tools/xcbuild/platform.nix  | 578 +------------------
 pkgs/development/tools/xcbuild/sdk.nix       |   4 +-
 pkgs/development/tools/xcbuild/toolchain.nix |  39 +-
 pkgs/development/tools/xcbuild/wrapper.nix   |   9 +-
 pkgs/top-level/all-packages.nix              |   6 +-
 6 files changed, 170 insertions(+), 611 deletions(-)

diff --git a/pkgs/development/tools/xcbuild/developer.nix b/pkgs/development/tools/xcbuild/developer.nix
index 993a5fb861a2..05e05def2ac2 100644
--- a/pkgs/development/tools/xcbuild/developer.nix
+++ b/pkgs/development/tools/xcbuild/developer.nix
@@ -1,15 +1,138 @@
-{stdenv, platform, toolchain, xcbuild, writeText}:
+{ stdenv, platform, toolchain, xcbuild, writeText }:
 
 let
 
-AbstractAssetCatalog = {
-    Type = "FileType";
-    Identifier = "folder.abstractassetcatalog";
-    BasedOn = "wrapper";
+  Tools = [
+    {
+      Identifier = "com.apple.build-tools.nmedit";
+      Type = "Tool";
+      Name = "Nmedit";
+    }
+    {
+      Identifier = "com.apple.compilers.resource-copier";
+      Type = "Tool";
+      Name = "Resource Copier";
+    }
+    {
+      Identifier = "com.apple.compilers.yacc";
+      Type = "Tool";
+      Name = "Yacc";
+      InputFileTypes = [ "sourcecode.yacc" ];
+      ExecDescription = "Yacc $(InputFile)";
+    }
+    {
+      Identifier = "com.apple.compilers.lex";
+      Type = "Tool";
+      Name = "Lex";
+      ExecDescription = "Lex $(InputFile)";
+      InputFileTypes = [ "sourcecode.lex" ];
+    }
+  ];
 
-    UTI = "com.apple.dt.abstractassetcatalog";
-    IsTransparent = "NO";
-};
+  Architectures = [
+    {
+		  Identifier = "Standard";
+	    Type = "Architecture";
+		  Name = "Standard Architectures (64-bit Intel)";
+		  RealArchitectures = [ "x86_64" ];
+      ArchitectureSetting = "ARCHS_STANDARD";
+    }
+    {
+      Identifier = "Universal";
+      Type = "Architecture";
+      Name = "Universal (64-bit Intel)";
+      RealArchitectures = [ "x86_64" ];
+      ArchitectureSetting = "ARCHS_STANDARD_32_64_BIT";
+    }
+    {
+      Identifier = "Native";
+      Type = "Architecture";
+      Name = "Native Architecture of Build Machine";
+      ArchitectureSetting = "NATIVE_ARCH_ACTUAL";
+    }
+    {
+      Identifier = "Standard64bit";
+      Type = "Architecture";
+      Name = "64-bit Intel";
+      RealArchitectures = [ "x86_64" ];
+      ArchitectureSetting = "ARCHS_STANDARD_64_BIT";
+    }
+    {
+      Identifier = "x86_64";
+      Type = "Architecture";
+      Name = "Intel 64-bit";
+    }
+    {
+      Identifier = "Standard_Including_64_bit";
+      Type = "Architecture";
+      Name = "Standard Architectures (including 64-bit)";
+      RealArchitectures = [ "x86_64" ];
+		  ArchitectureSetting = "ARCHS_STANDARD_INCLUDING_64_BIT";
+    }
+  ];
+
+  PackageTypes = [
+    {
+      Identifier = "com.apple.package-type.mach-o-executable";
+      Type = "PackageType";
+      Name = "Mach-O Executable";
+      DefaultBuildSettings = {
+        EXECUTABLE_NAME = "$(EXECUTABLE_PREFIX)$(PRODUCT_NAME)$(EXECUTABLE_VARIANT_SUFFIX)$(EXECUTABLE_SUFFIX)";
+        EXECUTABLE_PATH = "$(EXECUTABLE_NAME)";
+      };
+      ProductReference = {
+        FileType = "compiled.mach-o.executable";
+        Name = "$(EXECUTABLE_NAME)";
+      };
+    }
+    {
+      Identifier = "com.apple.package-type.mach-o-objfile";
+      Type = "PackageType";
+      Name = "Mach-O Object File";
+      DefaultBuildSettings = {
+        EXECUTABLE_NAME = "$(EXECUTABLE_PREFIX)$(PRODUCT_NAME)$(EXECUTABLE_VARIANT_SUFFIX)$(EXECUTABLE_SUFFIX)";
+        EXECUTABLE_PATH = "$(EXECUTABLE_NAME)";
+      };
+      ProductReference = {
+        FileType = "compiled.mach-o.objfile";
+        Name = "$(EXECUTABLE_NAME)";
+      };
+    }
+    {
+      Identifier = "com.apple.package-type.mach-o-dylib";
+      Type = "PackageType";
+      Name = "Mach-O Dynamic Library";
+      DefaultBuildSettings = {
+        EXECUTABLE_NAME = "$(EXECUTABLE_PREFIX)$(PRODUCT_NAME)$(EXECUTABLE_VARIANT_SUFFIX)$(EXECUTABLE_SUFFIX)";
+        EXECUTABLE_PATH = "$(EXECUTABLE_NAME)";
+      };
+      ProductReference = {
+        FileType = "compiled.mach-o.dylib";
+        Name = "$(EXECUTABLE_NAME)";
+      };
+    }
+  ];
+
+  ProductTypes = [
+    {
+      Identifier = "com.apple.product-type.tool";
+      Type = "ProductType";
+      Name = "Command-line Tool";
+      PackageTypes = [ "com.apple.package-type.mach-o-executable" ];
+    }
+    {
+      Identifier = "com.apple.product-type.objfile";
+      Type = "ProductType";
+      Name = "Object File";
+      PackageTypes = [ "com.apple.package-type.mach-o-objfile" ];
+    }
+    {
+      Identifier = "com.apple.product-type.library.dynamic";
+      Type = "ProductType";
+      Name = "Dynamic Library";
+      PackageTypes = [ "com.apple.package-type.mach-o-dylib" ];
+    }
+  ];
 
 in
 
@@ -20,7 +143,11 @@ stdenv.mkDerivation {
     mkdir -p $out/Contents/Developer/Library/Xcode/Specifications/
     cp ${xcbuild}/Library/Xcode/Specifications/* $out/Contents/Developer/Library/Xcode/Specifications/
 
-    plutil -convert xml1 ${writeText "folder.abstractassetcatalog" (builtins.toJSON AbstractAssetCatalog)} -o $out/Contents/Developer/Library/Xcode/Specifications/folder.abstractassetcatalog.xcspec
+    cd $out/Contents/Developer/Library/Xcode/Specifications/
+    plutil -convert xml1 -o Tools.xcspec ${writeText "Tools.xcspec" (builtins.toJSON Tools)}
+    plutil -convert xml1 -o Architectures.xcspec ${writeText "Architectures.xcspec" (builtins.toJSON Architectures)}
+    plutil -convert xml1 -o PackageTypes.xcspec ${writeText "PackageTypes.xcspec" (builtins.toJSON PackageTypes)}
+    plutil -convert xml1 -o ProductTypes.xcspec ${writeText "ProductTypes.xcspec" (builtins.toJSON ProductTypes)}
 
     mkdir -p $out/Contents/Developer/Platforms/
     cd $out/Contents/Developer/Platforms/
diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
index 692a673e5c9d..491f1d6309f8 100644
--- a/pkgs/development/tools/xcbuild/platform.nix
+++ b/pkgs/development/tools/xcbuild/platform.nix
@@ -11,576 +11,6 @@ let
     ProjectName = "OSXPlatformSupport";
   };
 
-  PackageTypes = [
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.mach-o-executable";
-        Name = "Mach-O Executable";
-        Description = "Mach-O executable";
-        DefaultBuildSettings = {
-            EXECUTABLE_PREFIX = "";
-            EXECUTABLE_SUFFIX = "";
-            EXECUTABLE_NAME = "$(EXECUTABLE_PREFIX)$(PRODUCT_NAME)$(EXECUTABLE_VARIANT_SUFFIX)$(EXECUTABLE_SUFFIX)";
-            EXECUTABLE_PATH = "$(EXECUTABLE_NAME)";
-        };
-        ProductReference = {
-            FileType = "compiled.mach-o.executable";
-            Name = "$(EXECUTABLE_NAME)";
-            IsLaunchable = "YES";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.mach-o-objfile";
-        Name = "Mach-O Object File";
-        Description = "Mach-O Object File";
-        DefaultBuildSettings = {
-            EXECUTABLE_PREFIX = "";
-            EXECUTABLE_SUFFIX = "";
-            EXECUTABLE_NAME = "$(EXECUTABLE_PREFIX)$(PRODUCT_NAME)$(EXECUTABLE_VARIANT_SUFFIX)$(EXECUTABLE_SUFFIX)";
-            EXECUTABLE_PATH = "$(EXECUTABLE_NAME)";
-        };
-        ProductReference = {
-            FileType = "compiled.mach-o.objfile";
-            Name = "$(EXECUTABLE_NAME)";
-            IsLaunchable = "NO";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.mach-o-dylib";
-        Name = "Mach-O Dynamic Library";
-        Description = "Mach-O dynamic library";
-        DefaultBuildSettings = {
-            EXECUTABLE_PREFIX = "";
-            EXECUTABLE_SUFFIX = "";
-            EXECUTABLE_NAME = "$(EXECUTABLE_PREFIX)$(PRODUCT_NAME)$(EXECUTABLE_VARIANT_SUFFIX)$(EXECUTABLE_SUFFIX)";
-            EXECUTABLE_PATH = "$(EXECUTABLE_NAME)";
-        };
-        ProductReference = {
-            FileType = "compiled.mach-o.dylib";
-            Name = "$(EXECUTABLE_NAME)";
-            IsLaunchable = "NO";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.static-library";
-        Name = "Mach-O Static Library";
-        Description = "Mach-O static library";
-        DefaultBuildSettings = {
-            EXECUTABLE_PREFIX = "lib";
-            EXECUTABLE_SUFFIX = ".a";
-            EXECUTABLE_NAME = "$(EXECUTABLE_PREFIX)$(PRODUCT_NAME)$(EXECUTABLE_VARIANT_SUFFIX)$(EXECUTABLE_SUFFIX)";
-            EXECUTABLE_PATH = "$(EXECUTABLE_NAME)";
-        };
-        ProductReference = {
-            FileType = "archive.ar";
-            Name = "$(EXECUTABLE_NAME)";
-            IsLaunchable = "NO";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.mach-o-bundle";
-        Name = "Mach-O Loadable";
-        Description = "Mach-O loadable";
-        DefaultBuildSettings = {
-            EXECUTABLE_PREFIX = "";
-            EXECUTABLE_SUFFIX = ".dylib";
-            EXECUTABLE_NAME = "$(EXECUTABLE_PREFIX)$(PRODUCT_NAME)$(EXECUTABLE_VARIANT_SUFFIX)$(EXECUTABLE_SUFFIX)";
-            EXECUTABLE_PATH = "$(EXECUTABLE_NAME)";
-        };
-        ProductReference = {
-            FileType = "compiled.mach-o.bundle";
-            Name = "$(EXECUTABLE_NAME)";
-            IsLaunchable = "NO";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.wrapper";
-        Name = "Wrapper";
-        Description = "Wrapper";
-        DefaultBuildSettings = {
-            WRAPPER_PREFIX = "";
-            WRAPPER_SUFFIX = ".bundle";
-            WRAPPER_NAME = "$(WRAPPER_PREFIX)$(PRODUCT_NAME)$(WRAPPER_SUFFIX)";
-            CONTENTS_FOLDER_PATH = "$(WRAPPER_NAME)/Contents";
-            EXECUTABLE_PREFIX = "";
-            EXECUTABLE_SUFFIX = "";
-            EXECUTABLE_NAME = "$(EXECUTABLE_PREFIX)$(PRODUCT_NAME)$(EXECUTABLE_VARIANT_SUFFIX)$(EXECUTABLE_SUFFIX)";
-            EXECUTABLE_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/MacOS";
-            EXECUTABLE_PATH = "$(EXECUTABLE_FOLDER_PATH)/$(EXECUTABLE_NAME)";
-            INFOPLIST_PATH = "$(CONTENTS_FOLDER_PATH)/Info.plist";
-            INFOSTRINGS_PATH = "$(LOCALIZED_RESOURCES_FOLDER_PATH)/InfoPlist.strings";
-            PKGINFO_PATH = "$(CONTENTS_FOLDER_PATH)/PkgInfo";
-            PBDEVELOPMENTPLIST_PATH = "$(CONTENTS_FOLDER_PATH)/pbdevelopment.plist";
-            VERSIONPLIST_PATH = "$(CONTENTS_FOLDER_PATH)/version.plist";
-            PUBLIC_HEADERS_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/Headers";
-            PRIVATE_HEADERS_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/PrivateHeaders";
-            EXECUTABLES_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/Executables";                      FRAMEWORKS_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/Frameworks";
-            SHARED_FRAMEWORKS_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/SharedFrameworks";
-            SHARED_SUPPORT_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/SharedSupport";
-            UNLOCALIZED_RESOURCES_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/Resources";
-            LOCALIZED_RESOURCES_FOLDER_PATH = "$(UNLOCALIZED_RESOURCES_FOLDER_PATH)/$(DEVELOPMENT_LANGUAGE).lproj";
-            DOCUMENTATION_FOLDER_PATH = "$(LOCALIZED_RESOURCES_FOLDER_PATH)/Documentation";
-            PLUGINS_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/PlugIns";
-            SCRIPTS_FOLDER_PATH = "$(UNLOCALIZED_RESOURCES_FOLDER_PATH)/Scripts";
-            JAVA_FOLDER_PATH = "$(UNLOCALIZED_RESOURCES_FOLDER_PATH)/Java";
-        };
-        ProductReference = {
-            FileType = "wrapper.cfbundle";
-            Name = "$(WRAPPER_NAME)";
-            IsLaunchable = "NO";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.wrapper.shallow";
-        BasedOn = "com.apple.package-type.wrapper";
-        Name = "Wrapper (Shallow)";
-        Description = "Shallow Wrapper";
-        DefaultBuildSettings = {
-            CONTENTS_FOLDER_PATH = "$(WRAPPER_NAME)";
-            EXECUTABLE_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)";
-            UNLOCALIZED_RESOURCES_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)";
-            SHALLOW_BUNDLE = "YES";
-        };
-        ProductReference = {
-            FileType = "wrapper.cfbundle";
-            Name = "$(WRAPPER_NAME)";
-            IsLaunchable = "NO";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.wrapper.application";
-        BasedOn = "com.apple.package-type.wrapper";
-        Name = "Application Wrapper";
-        Description = "Application Wrapper";
-        DefaultBuildSettings = {
-            GENERATE_PKGINFO_FILE = "YES";
-        };
-        ProductReference = {
-            FileType = "wrapper.application";
-            Name = "$(WRAPPER_NAME)";
-            IsLaunchable = "YES";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.wrapper.application.shallow";
-        BasedOn = "com.apple.package-type.wrapper.shallow";
-        Name = "Application Wrapper (Shallow)";
-        Description = "Shallow Application Wrapper";
-        DefaultBuildSettings = {
-            UNLOCALIZED_RESOURCES_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)";
-            GENERATE_PKGINFO_FILE = "YES";
-            SHALLOW_BUNDLE = "YES";
-        };
-        ProductReference = {
-            FileType = "wrapper.application";
-            Name = "$(WRAPPER_NAME)";
-            IsLaunchable = "YES";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.wrapper.framework";
-        Name = "Framework Wrapper";
-        Description = "Framework wrapper";
-        DefaultBuildSettings = {
-            WRAPPER_PREFIX = "";
-            WRAPPER_SUFFIX = ".framework";
-            WRAPPER_NAME = "$(WRAPPER_PREFIX)$(PRODUCT_NAME)$(WRAPPER_SUFFIX)";
-            VERSIONS_FOLDER_PATH = "$(WRAPPER_NAME)/Versions";
-            CONTENTS_FOLDER_PATH = "$(VERSIONS_FOLDER_PATH)/$(FRAMEWORK_VERSION)";
-            CURRENT_VERSION = "Current";
-            EXECUTABLE_PREFIX = "";
-            EXECUTABLE_SUFFIX = "";
-            EXECUTABLE_NAME = "$(EXECUTABLE_PREFIX)$(PRODUCT_NAME)$(EXECUTABLE_VARIANT_SUFFIX)$(EXECUTABLE_SUFFIX)";
-            EXECUTABLE_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)";
-            EXECUTABLE_PATH = "$(EXECUTABLE_FOLDER_PATH)/$(EXECUTABLE_NAME)";
-            INFOPLIST_PATH = "$(UNLOCALIZED_RESOURCES_FOLDER_PATH)/Info.plist";
-            INFOPLISTSTRINGS_PATH = "$(LOCALIZED_RESOURCES_FOLDER_PATH)/InfoPlist.strings";
-            PKGINFO_PATH = "$(WRAPPER_NAME)/PkgInfo";
-            PBDEVELOPMENTPLIST_PATH = "$(CONTENTS_FOLDER_PATH)/pbdevelopment.plist";
-            VERSIONPLIST_PATH = "$(UNLOCALIZED_RESOURCES_FOLDER_PATH)/version.plist";
-            PUBLIC_HEADERS_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/Headers";
-            PRIVATE_HEADERS_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/PrivateHeaders";
-            EXECUTABLES_FOLDER_PATH = "$(LOCALIZED_RESOURCES_FOLDER_PATH)";                       FRAMEWORKS_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/Frameworks";
-            SHARED_FRAMEWORKS_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/SharedFrameworks";
-            SHARED_SUPPORT_FOLDER_PATH = "$(UNLOCALIZED_RESOURCES_FOLDER_PATH)";
-            UNLOCALIZED_RESOURCES_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/Resources";
-            LOCALIZED_RESOURCES_FOLDER_PATH = "$(UNLOCALIZED_RESOURCES_FOLDER_PATH)/$(DEVELOPMENT_LANGUAGE).lproj";
-            DOCUMENTATION_FOLDER_PATH = "$(LOCALIZED_RESOURCES_FOLDER_PATH)/Documentation";
-            PLUGINS_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)/PlugIns";
-            SCRIPTS_FOLDER_PATH = "$(UNLOCALIZED_RESOURCES_FOLDER_PATH)/Scripts";
-            JAVA_FOLDER_PATH = "$(UNLOCALIZED_RESOURCES_FOLDER_PATH)/Java";
-            CODESIGNING_FOLDER_PATH = "$(TARGET_BUILD_DIR)/$(CONTENTS_FOLDER_PATH)";
-        };
-        ProductReference = {
-            FileType = "wrapper.framework";
-            Name = "$(WRAPPER_NAME)";
-            IsLaunchable = "NO";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.wrapper.framework.static";
-        Name = "Mach-O Static Framework";
-        Description = "Mach-O static framework";
-        BasedOn = "com.apple.package-type.wrapper.framework";
-        DefaultBuildSettings = {
-            EXECUTABLE_PREFIX = "";
-            EXECUTABLE_SUFFIX = "";
-            EXECUTABLE_NAME = "$(EXECUTABLE_PREFIX)$(PRODUCT_NAME)$(EXECUTABLE_VARIANT_SUFFIX)$(EXECUTABLE_SUFFIX)";
-        };
-        ProductReference = {
-            FileType = "wrapper.framework.static";
-            Name = "$(WRAPPER_NAME)";
-            IsLaunchable = "NO";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.wrapper.framework.shallow";
-        Name = "Shallow Framework Wrapper";
-        Description = "Shallow framework wrapper";
-        BasedOn = "com.apple.package-type.wrapper.framework";
-        DefaultBuildSettings = {
-            CONTENTS_FOLDER_PATH = "$(WRAPPER_NAME)";
-            VERSIONS_FOLDER_PATH = "$(WRAPPER_NAME)";
-            UNLOCALIZED_RESOURCES_FOLDER_PATH = "$(CONTENTS_FOLDER_PATH)";
-            SHALLOW_BUNDLE = "YES";
-        };
-        ProductReference = {
-            FileType = "wrapper.framework";
-            Name = "$(WRAPPER_NAME)";
-            IsLaunchable = "NO";
-        };
-    }
-    {
-        Type = "PackageType";
-        Identifier = "com.apple.package-type.bundle.unit-test";
-        BasedOn = "com.apple.package-type.wrapper";
-        Name = "Unit Test Bundle";
-        Description = "Unit Test Bundle";
-        DefaultBuildSettings = {
-            WRAPPER_SUFFIX = "xctest";
-        };
-        ProductReference = {
-            FileType = "wrapper.cfbundle";
-            Name = "$(WRAPPER_NAME)";
-            IsLaunchable = "NO";
-        };
-    }
-  ];
-
-  ProductTypes = [
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.tool";
-        Class = "PBXToolProductType";
-        Name = "Command-line Tool";
-        Description = "Standalone command-line tool";
-        IconNamePrefix = "TargetExecutable";
-        DefaultTargetName = "Command-line Tool";
-        DefaultBuildProperties = {
-            FULL_PRODUCT_NAME = "$(EXECUTABLE_NAME)";
-            EXECUTABLE_PREFIX = "";
-            EXECUTABLE_SUFFIX = "";
-            REZ_EXECUTABLE = "YES";
-            INSTALL_PATH = "/homeless-shelter";
-            FRAMEWORK_FLAG_PREFIX = "-framework";
-            LIBRARY_FLAG_PREFIX = "-l";
-            LIBRARY_FLAG_NOSPACE = "YES";
-            GCC_DYNAMIC_NO_PIC = "NO";
-            GCC_SYMBOLS_PRIVATE_EXTERN = "YES";
-            GCC_INLINES_ARE_PRIVATE_EXTERN = "YES";
-            STRIP_STYLE = "all";
-            CODE_SIGNING_ALLOWED = "YES";
-        };
-        PackageTypes = [
-            "com.apple.package-type.mach-o-executable"
-        ];
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.objfile";
-        Class = "XCStandaloneExecutableProductType";
-        Name = "Object File";
-        Description = "Object File";
-        IconNamePrefix = "TargetPlugin";
-        DefaultTargetName = "Object File";
-        DefaultBuildProperties = {
-            FULL_PRODUCT_NAME = "$(EXECUTABLE_NAME)";
-            MACH_O_TYPE = "mh_object";
-            LINK_WITH_STANDARD_LIBRARIES = "NO";
-            REZ_EXECUTABLE = "YES";
-            EXECUTABLE_SUFFIX = ".$(EXECUTABLE_EXTENSION)";
-            EXECUTABLE_EXTENSION = "o";
-            PUBLIC_HEADERS_FOLDER_PATH = "/homeless-shelter";
-            PRIVATE_HEADERS_FOLDER_PATH = "/homeless-shelter";
-            INSTALL_PATH = "/homeless-shelter";
-            FRAMEWORK_FLAG_PREFIX = "-framework";
-            LIBRARY_FLAG_PREFIX = "-l";
-            LIBRARY_FLAG_NOSPACE = "YES";
-            SKIP_INSTALL = "YES";
-            STRIP_STYLE = "debugging";
-            GCC_INLINES_ARE_PRIVATE_EXTERN = "YES";
-            KEEP_PRIVATE_EXTERNS = "YES";
-            DEAD_CODE_STRIPPING = "NO";
-        };
-        PackageTypes = [
-            "com.apple.package-type.mach-o-objfile"
-        ];
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.library.dynamic";
-        Class = "PBXDynamicLibraryProductType";
-        Name = "Dynamic Library";
-        Description = "Dynamic library";
-        IconNamePrefix = "TargetLibrary";
-        DefaultTargetName = "Dynamic Library";
-        DefaultBuildProperties = {
-            FULL_PRODUCT_NAME = "$(EXECUTABLE_NAME)";
-            MACH_O_TYPE = "mh_dylib";
-            REZ_EXECUTABLE = "YES";
-            EXECUTABLE_SUFFIX = ".$(EXECUTABLE_EXTENSION)";
-            EXECUTABLE_EXTENSION = "dylib";
-            PUBLIC_HEADERS_FOLDER_PATH = "/homeless-shelter";
-            PRIVATE_HEADERS_FOLDER_PATH = "/homeless-shelter";
-            INSTALL_PATH = "/homeless-shelter";
-            DYLIB_INSTALL_NAME_BASE = "$(INSTALL_PATH)";
-            LD_DYLIB_INSTALL_NAME = "$(DYLIB_INSTALL_NAME_BASE:standardizepath)/$(EXECUTABLE_PATH)";
-            DYLIB_COMPATIBILITY_VERSION = "1";
-            DYLIB_CURRENT_VERSION = "1";
-            FRAMEWORK_FLAG_PREFIX = "-framework";
-            LIBRARY_FLAG_PREFIX = "-l";
-            LIBRARY_FLAG_NOSPACE = "YES";
-            STRIP_STYLE = "debugging";
-            GCC_INLINES_ARE_PRIVATE_EXTERN = "YES";
-            CODE_SIGNING_ALLOWED = "YES";
-        };
-        PackageTypes = [
-            "com.apple.package-type.mach-o-dylib"
-        ];
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.library.static";
-        Class = "PBXStaticLibraryProductType";
-        Name = "Static Library";
-        Description = "Static library";
-        IconNamePrefix = "TargetLibrary";
-        DefaultTargetName = "Static Library";
-        DefaultBuildProperties = {
-            FULL_PRODUCT_NAME = "$(EXECUTABLE_NAME)";
-            MACH_O_TYPE = "staticlib";
-            REZ_EXECUTABLE = "YES";
-            EXECUTABLE_PREFIX = "lib";
-            EXECUTABLE_SUFFIX = ".$(EXECUTABLE_EXTENSION)";
-            EXECUTABLE_EXTENSION = "a";
-            PUBLIC_HEADERS_FOLDER_PATH = "/homeless-shelter";
-            PRIVATE_HEADERS_FOLDER_PATH = "/homeless-shelter";
-            INSTALL_PATH = "/homeless-shelter";
-            FRAMEWORK_FLAG_PREFIX = "-framework";
-            LIBRARY_FLAG_PREFIX = "-l";
-            LIBRARY_FLAG_NOSPACE = "YES";
-            STRIP_STYLE = "debugging";
-            SEPARATE_STRIP = "YES";
-        };
-        AlwaysPerformSeparateStrip = "YES";
-        PackageTypes = [
-            "com.apple.package-type.static-library"
-        ];
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.bundle";
-        Class = "PBXBundleProductType";
-        Name = "Bundle";
-        Description = "Generic bundle";
-        IconNamePrefix = "TargetPlugin";
-        DefaultTargetName = "Bundle";
-        DefaultBuildProperties = {
-            FULL_PRODUCT_NAME = "$(WRAPPER_NAME)";
-            MACH_O_TYPE = "mh_bundle";
-            WRAPPER_PREFIX = "";
-            WRAPPER_SUFFIX = ".$(WRAPPER_EXTENSION)";
-            WRAPPER_EXTENSION = "bundle";
-            WRAPPER_NAME = "$(WRAPPER_PREFIX)$(PRODUCT_NAME)$(WRAPPER_SUFFIX)";
-            FRAMEWORK_FLAG_PREFIX = "-framework";
-            LIBRARY_FLAG_PREFIX = "-l";
-            LIBRARY_FLAG_NOSPACE = "YES";
-            STRIP_STYLE = "non-global";
-            GCC_INLINES_ARE_PRIVATE_EXTERN = "YES";
-            CODE_SIGNING_ALLOWED = "YES";
-        };
-        PackageTypes = [
-            "com.apple.package-type.wrapper"
-            "com.apple.package-type.wrapper.shallow"
-        ];
-        IsWrapper = "YES";
-        HasInfoPlist = "YES";
-        HasInfoPlistStrings = "YES";
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.bundle.shallow";
-        BasedOn = "com.apple.product-type.bundle";
-        Class = "PBXBundleProductType";
-        Name = "Bundle (Shallow)";
-        Description = "Bundle (Shallow)";
-        PackageTypes = [
-            "com.apple.package-type.wrapper.shallow"
-        ];
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.application";
-        BasedOn = "com.apple.product-type.bundle";
-        Class = "PBXApplicationProductType";
-        Name = "Application";
-        Description = "Application";
-        IconNamePrefix = "TargetApp";
-        DefaultTargetName = "Application";
-        DefaultBuildProperties = {
-            MACH_O_TYPE = "mh_execute";
-            GCC_DYNAMIC_NO_PIC = "NO";
-            GCC_SYMBOLS_PRIVATE_EXTERN = "YES";
-            GCC_INLINES_ARE_PRIVATE_EXTERN = "YES";
-            WRAPPER_SUFFIX = ".$(WRAPPER_EXTENSION)";
-            WRAPPER_EXTENSION = "app";
-            INSTALL_PATH = "$(LOCAL_APPS_DIR)";
-            STRIP_STYLE = "all";
-            CODE_SIGNING_ALLOWED = "YES";
-        };
-        PackageTypes = [
-            "com.apple.package-type.wrapper.application"
-        ];
-        CanEmbedAddressSanitizerLibraries = "YES";
-        RunpathSearchPathForEmbeddedFrameworks = "@executable_path/../Frameworks";
-        ValidateEmbeddedBinaries = "YES";
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.application.shallow";
-        BasedOn = "com.apple.product-type.application";
-        Class = "PBXApplicationProductType";
-        Name = "Application (Shallow Bundle)";
-        Description = "Application (Shallow Bundle)";
-        PackageTypes = [
-            "com.apple.package-type.wrapper.application.shallow"
-        ];
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.framework";
-        BasedOn = "com.apple.product-type.bundle";
-        Class = "PBXFrameworkProductType";
-        Name = "Framework";
-        Description = "Framework";
-        IconNamePrefix = "TargetFramework";
-        DefaultTargetName = "Framework";
-        DefaultBuildProperties = {
-            MACH_O_TYPE = "mh_dylib";
-            FRAMEWORK_VERSION = "A";
-            WRAPPER_SUFFIX = ".$(WRAPPER_EXTENSION)";
-            WRAPPER_EXTENSION = "framework";
-            INSTALL_PATH = "$(LOCAL_LIBRARY_DIR)/Frameworks";
-            DYLIB_INSTALL_NAME_BASE = "$(INSTALL_PATH)";
-            LD_DYLIB_INSTALL_NAME = "$(DYLIB_INSTALL_NAME_BASE:standardizepath)/$(EXECUTABLE_PATH)";
-            STRIP_STYLE = "debugging";
-            CODE_SIGNING_ALLOWED = "YES";
-        };
-        PackageTypes = [
-            "com.apple.package-type.wrapper.framework"
-        ];
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.framework.shallow";
-        BasedOn = "com.apple.product-type.framework";
-        Class = "PBXFrameworkProductType";
-        Name = "Framework (Shallow Bundle)";
-        Description = "Framework (Shallow Bundle)";
-        PackageTypes = [
-            "com.apple.package-type.wrapper.framework.shallow"
-        ];
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.framework.static";
-        BasedOn = "com.apple.product-type.framework";
-        Class = "XCStaticFrameworkProductType";
-        Name = "Static Framework";
-        Description = "Static Framework";
-        IconNamePrefix = "TargetFramework";
-        DefaultTargetName = "Static Framework";
-        DefaultBuildProperties = {
-            MACH_O_TYPE = "staticlib";
-            FRAMEWORK_VERSION = "A";
-            WRAPPER_SUFFIX = ".$(WRAPPER_EXTENSION)";
-            WRAPPER_EXTENSION = "framework";
-            INSTALL_PATH = "$(LOCAL_LIBRARY_DIR)/Frameworks";
-            DYLIB_INSTALL_NAME_BASE = "";
-            LD_DYLIB_INSTALL_NAME = "";
-            SEPARATE_STRIP = "YES";
-            GCC_INLINES_ARE_PRIVATE_EXTERN = "NO";
-            CODE_SIGNING_ALLOWED = "NO";
-        };
-        AlwaysPerformSeparateStrip = "YES";
-        PackageTypes = [
-            "com.apple.package-type.wrapper.framework.static"
-        ];
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.bundle.unit-test";
-        BasedOn = "com.apple.product-type.bundle";
-        Class = "PBXXCTestBundleProductType";
-        Name = "Unit Test Bundle";
-        Description = "Unit Test Bundle";
-        DefaultBuildProperties = {
-            WRAPPER_EXTENSION = "xctest";
-            PRODUCT_SPECIFIC_LDFLAGS = "-framework XCTest";
-            PRODUCT_TYPE_FRAMEWORK_SEARCH_PATHS = "$(TEST_FRAMEWORK_SEARCH_PATHS)";
-            TEST_FRAMEWORK_SEARCH_PATHS = [
-                "$(inherited)"
-                "$(PLATFORM_DIR)/Developer/Library/Frameworks"
-            ];
-        };
-        PackageTypes = [
-            "com.apple.package-type.bundle.unit-test"
-        ];
-    }
-    {
-        Type = "ProductType";
-        Identifier = "com.apple.product-type.bundle.ui-testing";
-        BasedOn = "com.apple.product-type.bundle.unit-test";
-        Class = "PBXXCTestBundleProductType";
-        Name = "UI Testing Bundle";
-        Description = "UI Testing Bundle";
-        DefaultBuildProperties = {
-            WRAPPER_EXTENSION = "xctest";
-            USES_XCTRUNNER = "YES";
-            PRODUCT_SPECIFIC_LDFLAGS = "-framework XCTest";
-            PRODUCT_TYPE_FRAMEWORK_SEARCH_PATHS = "$(TEST_FRAMEWORK_SEARCH_PATHS)";
-            TEST_FRAMEWORK_SEARCH_PATHS = [
-                "$(inherited)"
-                "$(PLATFORM_DIR)/Developer/Library/Frameworks"
-            ];
-        };
-        PackageTypes = [
-            "com.apple.package-type.bundle.unit-test"
-        ];
-    }
-  ];
-
 in
 
 stdenv.mkDerivation {
@@ -590,12 +20,8 @@ stdenv.mkDerivation {
     mkdir -p $out/
     cd $out/
 
-    /usr/bin/plutil -convert xml1 -o Info.plist ${writeText "Info.plist" (builtins.toJSON Info)}
-    /usr/bin/plutil -convert xml1 -o version.plist ${writeText "version.plist" (builtins.toJSON Version)}
-
-    mkdir -p $out/Developer/Library/Xcode/Specifications/
-    /usr/bin/plutil -convert xml1 -o $out/Developer/Library/Xcode/Specifications/ProductTypes.xcspec ${writeText "ProductTypes.xcspec" (builtins.toJSON ProductTypes)}
-    /usr/bin/plutil -convert xml1 -o $out/Developer/Library/Xcode/Specifications/PackageTypes.xcspec ${writeText "PackageTypes.xcspec" (builtins.toJSON PackageTypes)}
+    plutil -convert xml1 -o Info.plist ${writeText "Info.plist" (builtins.toJSON Info)}
+    plutil -convert xml1 -o version.plist ${writeText "version.plist" (builtins.toJSON Version)}
 
     mkdir -p $out/Developer/SDKs/
     cd $out/Developer/SDKs/
diff --git a/pkgs/development/tools/xcbuild/sdk.nix b/pkgs/development/tools/xcbuild/sdk.nix
index 11131fcd9cfa..7d587249bf8e 100644
--- a/pkgs/development/tools/xcbuild/sdk.nix
+++ b/pkgs/development/tools/xcbuild/sdk.nix
@@ -23,9 +23,9 @@ stdenv.mkDerivation {
   buildInputs = [ xcbuild ];
   buildCommand = ''
     mkdir -p $out/
-    /usr/bin/plutil -convert xml1 -o $out/SDKSettings.plist ${writeText "SDKSettings.json" (builtins.toJSON SDKSettings)}
+    plutil -convert xml1 -o $out/SDKSettings.plist ${writeText "SDKSettings.json" (builtins.toJSON SDKSettings)}
 
     mkdir -p $out/System/Library/CoreServices/
-    /usr/bin/plutil -convert xml1 -o $out/System/Library/CoreServices/SystemVersion.plist ${writeText "SystemVersion.plist" (builtins.toJSON SystemVersion)}
+    plutil -convert xml1 -o $out/System/Library/CoreServices/SystemVersion.plist ${writeText "SystemVersion.plist" (builtins.toJSON SystemVersion)}
   '';
 }
diff --git a/pkgs/development/tools/xcbuild/toolchain.nix b/pkgs/development/tools/xcbuild/toolchain.nix
index 05fcd60c5873..e86536c45983 100644
--- a/pkgs/development/tools/xcbuild/toolchain.nix
+++ b/pkgs/development/tools/xcbuild/toolchain.nix
@@ -1,5 +1,6 @@
 {stdenv, writeText, toolchainName, xcbuild
-, cc, cctools, llvm, yacc, flex, m4, unifdef, bootstrap_cmds}:
+, cc, llvm, cctools, gcc, bootstrap_cmds, binutils
+, yacc, flex, m4, unifdef, gperf, indent, ctags, makeWrapper}:
 
 let
 
@@ -11,11 +12,11 @@ in
 
 stdenv.mkDerivation {
   name = "nixpkgs.xctoolchain";
-  buildInputs = [ xcbuild ];
-  propagatedBuildInputs = [ cc cctools llvm ];
+  buildInputs = [ xcbuild makeWrapper ];
+  propagatedBuildInputs = [ cc cctools llvm gcc bootstrap_cmds binutils yacc flex m4 unifdef gperf indent ];
   buildCommand = ''
     mkdir -p $out
-    /usr/bin/plutil -convert xml1 -o $out/ToolchainInfo.plist ${writeText "ToolchainInfo.plist" (builtins.toJSON ToolchainInfo)}
+    plutil -convert xml1 -o $out/ToolchainInfo.plist ${writeText "ToolchainInfo.plist" (builtins.toJSON ToolchainInfo)}
 
     mkdir -p $out/usr/include
     mkdir -p $out/usr/lib
@@ -27,10 +28,8 @@ stdenv.mkDerivation {
     ln -s ${cc}/bin/cpp
     ln -s ${cc}/bin/c++
     ln -s ${cc}/bin/cc
-    ln -s cc clang
     ln -s c++ clang++
-    ln -s cc c89
-    ln -s cc c99
+    ln -s cc clang
 
     ln -s ${cctools}/bin/ar
     ln -s ${cctools}/bin/as
@@ -66,7 +65,9 @@ stdenv.mkDerivation {
     ln -s ${yacc}/bin/bison
     ln -s ${flex}/bin/flex
     ln -s ${flex}/bin/flex++
+
     ln -s flex lex
+
     ln -s ${m4}/bin/m4
     ln -s m4 gm4
 
@@ -74,27 +75,31 @@ stdenv.mkDerivation {
     ln -s ${unifdef}/bin/unifdefall
 
     ln -s ${bootstrap_cmds}/bin/mig
+
+    ln -s ${gperf}/bin/gperf
+    ln -s ${gcc}/bin/gcov
+    ln -s ${gcc}/bin/mkdep
+    ln -s ${indent}/bin/indent
+    ln -s ${binutils}/bin/lipo
+    ln -s ${ctags}/bin/ctags
   '';
 }
 
 # other commands in /bin/
 #   asa
-#   cmpdylib
-#   ctags
-#   ctf_insert
+#   cmpdylib (in cctools)
+#   ctf_insert (in cctools)
 #   dwarfdump
-#   gcov
-#   gperf
-#   indent
-#   lipo
 #   lorder
-#   mkdep
 #   rebase
-#   rpcgen
+#   rpcgen (in developer_cmds)
+#   what
+
+
+# swift: see #11463
 #   swift
 #   swift-compress
 #   swift-demangle
 #   swift-stdlib-tool
 #   swift-update
 #   swiftc
-#   what
diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
index b8e270ea1fff..ef4ab245ec0c 100644
--- a/pkgs/development/tools/xcbuild/wrapper.nix
+++ b/pkgs/development/tools/xcbuild/wrapper.nix
@@ -1,19 +1,18 @@
 { stdenv, callPackage, makeWrapper, writeText, CoreServices, ImageIO, CoreGraphics
-, cctools, bootstrap_cmds}:
+, cctools, bootstrap_cmds, binutils}:
 
 let
 
   toolchainName = "com.apple.dt.toolchain.XcodeDefault";
   platformName = "com.apple.platform.macosx";
-  sdkName = "macosx10.9";
+  sdkName = "macosx10.10";
 
   xcbuild = callPackage ./default.nix {
     inherit CoreServices ImageIO CoreGraphics;
   };
 
   toolchain = callPackage ./toolchain.nix {
-    inherit cctools bootstrap_cmds toolchainName xcbuild;
-    cc = stdenv.cc;
+    inherit cctools bootstrap_cmds toolchainName xcbuild binutils;
   };
 
   sdk = callPackage ./sdk.nix {
@@ -29,7 +28,7 @@ let
   };
 
   xcconfig = writeText "nix.xcconfig" ''
-SDKROOT=${sdkName}
+    SDKROOT=${sdkName}
   '';
 
 in
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5775d9c33b30..bf91489c8927 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6432,7 +6432,7 @@ in
 
   xcbuild  = callPackage ../development/tools/xcbuild/wrapper.nix {
     inherit (darwin.apple_sdk.frameworks) CoreServices CoreGraphics ImageIO;
-    inherit (darwin) cctools bootstrap_cmds;
+    inherit (darwin) cctools bootstrap_cmds binutils;
   };
 
   xmlindent = callPackage ../development/web/xmlindent {};
@@ -17378,5 +17378,7 @@ in
 
   nitrokey-app = callPackage ../tools/security/nitrokey-app { };
 
-  adv_cmds = callPackage ../os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix {};
+  adv_cmds = callPackage ../os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix {
+    inherit (darwin.apple_sdk.libs) xpc;
+  };
 }
