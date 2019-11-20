From: "JamesReynolds" <JamesReynolds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ms-python.python vscode extension fails with "... Couldn't find a valid ICU package ..."
Date: Wed, 20 Nov 2019 10:14:49 +0000
Message-ID: <73810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73810
X-GitHub-Login: JamesReynolds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After installing ms-python.python vscode extension the extension fails to start:

```
Process terminated. Couldn't find a valid ICU package installed on the system. Set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support.
   at System.Environment.FailFast(System.String)
   at System.Globalization.GlobalizationMode.GetGlobalizationInvariantMode()
   at System.Globalization.GlobalizationMode..cctor()
   at System.Globalization.CultureData.CreateCultureWithInvariantData()
   at System.Globalization.CultureData.get_Invariant()
   at System.Globalization.CultureInfo..cctor()
   at System.FormattableString.Invariant(System.FormattableString)
   at Microsoft.Python.Core.Services.ServiceManager.AddService(System.Object, System.Type)
   at Microsoft.Python.LanguageServer.Services.CoreShell..ctor()
   at Microsoft.Python.LanguageServer.Services.CoreShell.Create()
   at Microsoft.Python.LanguageServer.Server.Program.Main(System.String[])
Aborted (core dumped)
```

**To Reproduce**
Steps to reproduce the behavior:
1. Clone nkgpgs at 5ccbcf2ea56a597bc9818f59438ea9e669098cd2
2. Install using:

```
let 
  unstable = import nixpkgs/default.nix {};
in
  unstable.vscode-with-extensions.override {
        vscodeExtensions = with unstable.vscode-extensions; [
          ms-python.python
        ];
      }
```

**Expected behavior**
The extension loads correctly when a python file is loaded in vscode.
Also, when directly running the language server (`Microsoft.Python.LanguageServer`) there is no output.

**Additional context**
The binary can be fixed using:
```
patchelf --set-rpath /nix/store/5d57jfb6wk4m5hl7dfv46hc0wlnzkjlq-icu4c-64.2/lib System.Globalization.Native.so
patchelf --set-rpath /nix/store/z26dmlk813907qs472b1caj7pjdmv9bs-openssl-1.1.1d/lib System.Security.Cryptography.Native.OpenSsl.so
```
Unfortunately, the `postFixup` hook in `python/default.nix` appears to run _before_ the autoPatchelfHook stage - so any changes added there are undone.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 19.09.1292.e1843646b04 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1292.e1843646b04"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73810
