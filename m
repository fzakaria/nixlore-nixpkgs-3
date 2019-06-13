From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt macdeploytool complains about not finding qmlimportscanner
Date: Thu, 13 Jun 2019 16:31:58 +0000
Message-ID: <63093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63093
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running the `macdeploytool` provided by the `qt5.qttools` package, it complains about not finding the `qmlimportscanner` tool, which is provided by `q5.qtdeclarative`.

I have not found a suitable workaround, since it seems like the location of the scanner is hardcoded inside `macdeploytool` 😢 

### Steps to reproduce

Invoke `macdeploytool` on a project using Qt. How to use this tool is explained here: https://doc.qt.io/qt-5/deployment.html


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(raskolnikov): `"darwin, nixpkgs-19.09pre181045.61f0936d1cd"`
 - nixpkgs: `/Users/raskolnikov/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63093
