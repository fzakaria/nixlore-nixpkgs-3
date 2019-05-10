From: "jpgneves" <jpgneves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet cannot find libX11.so.6
Date: Fri, 10 May 2019 08:21:09 +0000
Message-ID: <61229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61229
X-GitHub-Login: jpgneves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When attempting to run the default application created by one of the Avalonia templates (e.g. `dotnet new avalonia.mvvm -o dotnet-example`), `dotnet` fails to find `libX11.so.6` despite `xorg.libX11` being installed. For example:

```
Unhandled Exception: System.DllNotFoundException: Unable to load shared library 'libX11.so.6' or one of its dependencies. In order to help diagnose loading problems, consider setting the LD_DEBUG environment variable: liblibX11.so.6.so: cannot open shared object file: No such file or directory
   at Avalonia.X11.XLib.XInitThreads()
   at Avalonia.X11.AvaloniaX11Platform.Initialize(X11PlatformOptions options) in D:\a\1\s\src\Avalonia.X11\X11Platform.cs:line 31
   at Avalonia.Controls.AppBuilderBase`1.Setup() in D:\a\1\s\src\Avalonia.Controls\AppBuilderBase.cs:line 302
   at Avalonia.Controls.AppBuilderBase`1.Start(AppMainDelegate main, String[] args) in D:\a\1\s\src\Avalonia.Controls\AppBuilderBase.cs:line 153
   at dotnet_example.Program.Main(String[] args) in /home/jneves/proj/dotnet-example/Program.cs:line 14
```

### Steps to reproduce

1. `nix-shell -p dotnet-sdk xorg.libX11 dotnetPackages.Nuget`
2. Install the Avalonia UI templates: `git clone https://github.com/AvaloniaUI/avalonia-dotnet-templates.git && dotnet new --install avalonia-dotnet-templates`
3. Create a new Avalonia UI app: `dotnet new avalonia.mvvm -o dotnet-example`
4. Try to run the app: `cd dotnet-example && dotnet run -f netcoreapp2.1`
5. You should now get the error as described above.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.03.172396.d740b2ee855 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172396.d740b2ee855"`
 - channels(jneves): `"nixpkgs-19.09pre178895.9ebc6ad944c, unstable-19.09pre179224.8e1852ac7e7"`
 - nixpkgs: `/home/jneves/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61229
