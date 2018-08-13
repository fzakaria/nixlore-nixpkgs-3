From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Visual Studio Code C# Extension cannot find Mono
Date: Mon, 13 Aug 2018 22:26:23 +0000
Message-ID: <44999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44999
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After installing the C# extension in Visual Studio Code and launching a C# project, the OmniSharp log will display the following message and error out after a timeout period:

`
/home/bill/.vscode/extensions/ms-vscode.csharp-1.15.2/.omnisharp/1.30.1/bin/mono.linux-x86_64: No such file or directory
`

### Steps to reproduce

1. Install `vscode`
2. Install `dotnet-sdk`
3. Install the C# extension from the built-in extension manager
4. Start a C# project
5. Open a .cs file and observe the "No such file or directory" message in the "Output" pane, under  "OmniSharp Log"

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.11, NixOS, 18.09pre149044.6afd19e699c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre149044.6afd19e699c"`
 - channels(bill): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44999
