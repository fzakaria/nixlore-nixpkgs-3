From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Fri, 16 Aug 2019 12:47:50 +0000
Message-ID: <47764.c521997293@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-521997293
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I tried to use this to add a system-wide custom keyboard layout. But this does not seem to work in gnome.

I have the following in my configuration.nix:
```
  services.xserver.layout = "esrodk,es,dk,ro";
  services.xserver.extraLayouts.esrodk = {
    description = "Spanish layout with romanian and danish diacritics";
    languages = ["spa"];
    symbolsFile = /etc/nixos/esrodk;
  };
```
When I build and log in gnome the new layout shows up as a language instead of a variant of a language layout.
I come from debian and there I applied the following patch:
```
diff -ur /usr/share/X11/xkb/symbols/es /usr/share/X11/xkb/symbols/es
--- /usr/share/X11/xkb/symbols/es	2019-02-10 22:47:30.962363954 +0100
+++ /usr/share/X11/xkb/symbols/es	2019-02-10 23:03:05.664200582 +0100
@@ -264,3 +264,29 @@
 	xkb_symbols "sun_type6" {
 	include "sun_vndr/es(sun_type6)"
 };
+
+partial alphanumeric_keys
+xkb_symbols "esrodk" {
+
+    include "es(basic)"
+
+    name[Group1]="Spanish +RO/DK";
+
+    key <AE10>	{ [         0,      equal,   0x00002260,       degree ]	};
+    key <AE11>	{ [apostrophe, question, doublelowquotemark, question ]	};
+    key <AE12>	{ [exclamdown, questiondown, rightdoublequotemark, exclam ]	};
+
+    key <AD01>  { [         q,          Q,  acircumflex,  Acircumflex ] };
+    key <AD02>	{ [         w,          W,        aring,	Aring ]	};
+    key <AD05>  { [         t,          T,    0x100021b,    0x100021a ] };
+    key <AD06>	{ [         y,          Y,    leftarrow,   rightarrow ]	};
+    key <AD07>	{ [         u,          U,    uparrow,      downarrow ]	};
+    key <AD08>  { [         i,          I,  icircumflex,  Icircumflex ] };
+
+    key <AC01>  { [         a,          A,       abreve,       Abreve ] };
+    key <AC02>  { [         s,          S,    0x1000219,    0x1000218 ] };
+
+    key <LSGT>	{ [      less,    greater,    	     ae,	   AE ]	};
+
+    include "level3(ralt_switch)"
+};
diff -ur /usr/share/X11/xkb/rules/evdev.lst /usr/share/X11/xkb/rules/evdev.lst
--- /usr/share/X11/xkb/rules/evdev.lst	2019-02-10 22:46:55.358727634 +0100
+++ /usr/share/X11/xkb/rules/evdev.lst	2019-02-10 23:02:15.597083721 +0100
@@ -650,6 +650,7 @@
   ast             es: Asturian (Spain, with bottom-dot H and bottom-dot L)
   cat             es: Catalan (Spain, with middle-dot L)
   mac             es: Spanish (Macintosh)
+  esrodk            es: Spanish (+RO/DK)
   nodeadkeys      se: Swedish (no dead keys)
   dvorak          se: Swedish (Dvorak)
   rus             se: Russian (Sweden, phonetic)
diff -ur /usr/share/X11/xkb/rules/evdev.xml /usr/share/X11/xkb/rules/evdev.xml
--- /usr/share/X11/xkb/rules/evdev.xml	2019-02-10 22:47:19.018488400 +0100
+++ /usr/share/X11/xkb/rules/evdev.xml	2019-02-10 23:03:57.375281353 +0100
@@ -4930,6 +4930,12 @@
             <description>Spanish (Macintosh)</description>
           </configItem>
         </variant>
+	<variant>
+          <configItem>
+            <name>esrodk</name>
+            <description>Spanish (+RO/DK)</description>
+          </configItem>
+        </variant>
       </variantList>
     </layout>
     <layout>
@@ -7388,4 +7394,4 @@
       </option>
     </group>
   </optionList>
-</xkbConfigRegistry>
\ Nici un element de linie nouă la sfârşitul fişierului
+</xkbConfigRegistry>
```
Now when I look at the files that get builded from configuration.nix ... in the evdev.lst there is an entry:
```
! model
..........
  teck227         Truly Ergonomic Computer Keyboard Model 227 (Wide Alt keys)
  teck229         Truly Ergonomic Computer Keyboard Model 229 (Standard sized Alt keys, additional Super and Menu key)
  esrodk 
! layout
...........
  md              Moldavian
  id              Indonesian (Jawi)
  my              Malay (Jawi, Arabic Keyboard)
  esrodk 
```
Note that esrodk has no human-friendly name.. this might be the reason it has issues with gnome-control-center region settings.

Note that even though it shows up as the first keyboard layout it is not used... and when trying to search within regional settings after this layout it does not show up.
![Screenshot](https://user-images.githubusercontent.com/7589338/63169270-a1fd2680-c036-11e9-96dd-4038b0130602.png)
