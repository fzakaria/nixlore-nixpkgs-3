From: "jammerful" <jammerful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mono{48,50,54}: Fix libgdiplus path in dll config map
Date: Fri, 19 Jan 2018 16:17:52 +0000
Message-ID: <34050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34050
X-GitHub-Login: jammerful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

mono/xbuild can't find libgdiplus library in versions 4.8 and greater. Below is difference between versions 4.6 and above:

${mono46}/etc/mono/config:
```
<dllmap dll="gdiplus" target="/nix/store/plmc9bs7k4r6szf1sd1ivf30h2mfb44g-libgdiplus-2.10.9/lib/libgdiplus.so" os="!windows"/>
<dllmap dll="gdiplus.dll" target="/nix/store/plmc9bs7k4r6szf1sd1ivf30h2mfb44g-libgdiplus-2.10.9/lib/libgdiplus.so"  os="!windows"/>
<dllmap dll="gdi32" target="/nix/store/plmc9bs7k4r6szf1sd1ivf30h2mfb44g-libgdiplus-2.10.9/lib/libgdiplus.so" os="!windows"/>
<dllmap dll="gdi32.dll" target="/nix/store/plmc9bs7k4r6szf1sd1ivf30h2mfb44g-libgdiplus-2.10.9/lib/libgdiplus.so" os="!windows"/>
```
${mono{48,50,54}}/etc/mono/config:
```
<dllmap dll="gdiplus" target="libgdiplus.so.0" os="!windows"/>
<dllmap dll="gdiplus.dll" target="libgdiplus.so.0"  os="!windows"/>
<dllmap dll="gdi32" target="libgdiplus.so.0" os="!windows"/>
<dllmap dll="gdi32.dll" target="libgdiplus.so.0" os="!windows"/>
```
This causes the following error to be thrown:
```
Unhandled Exception:
System.TypeInitializationException: The type initializer for 'System.Drawing.GDIPlus' threw an exception. ---> System.DllNotFoundException: libgdiplus.dylib
  at (wrapper managed-to-native) System.Drawing.GDIPlus:GdiplusStartup (ulong&,System.Drawing.GdiplusStartupInput&,System.Drawing.GdiplusStartupOutput&)
  at System.Drawing.GDIPlus..cctor () [0x000b0] in <5279de5321b24f0b8e1f255c47ecc93c>:0 
   --- End of inner exception stack trace ---
  at System.Drawing.Icon.Dispose () [0x00011] in <5279de5321b24f0b8e1f255c47ecc93c>:0 
  at (wrapper remoting-invoke-with-check) System.Drawing.Icon:Dispose ()
  at System.Drawing.Icon.Finalize () [0x00000] in <5279de5321b24f0b8e1f255c47ecc93c>:0 
[ERROR] FATAL UNHANDLED EXCEPTION: System.TypeInitializationException: The type initializer for 'System.Drawing.GDIPlus' threw an exception. ---> System.DllNotFoundException: libgdiplus.dylib
  at (wrapper managed-to-native) System.Drawing.GDIPlus:GdiplusStartup (ulong&,System.Drawing.GdiplusStartupInput&,System.Drawing.GdiplusStartupOutput&)
  at System.Drawing.GDIPlus..cctor () [0x000b0] in <5279de5321b24f0b8e1f255c47ecc93c>:0 
   --- End of inner exception stack trace ---
  at System.Drawing.Icon.Dispose () [0x00011] in <5279de5321b24f0b8e1f255c47ecc93c>:0 
  at (wrapper remoting-invoke-with-check) System.Drawing.Icon:Dispose ()
  at System.Drawing.Icon.Finalize () [0x00000] in <5279de5321b24f0b8e1f255c47ecc93c>:0
```
As you can see the sed doesn't work, as it is targeting the wrong string. So simply fix that. Also note **I tested that xbuild can now find the libgdiplus library**.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34050
base-commit: df925d6b7beba616d86359faf403e5c3fc75b9e7
