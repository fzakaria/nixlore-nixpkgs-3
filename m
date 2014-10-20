From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using `environment.etc."os-release".text` prepends the `etc/os-release` instead of replacing the file
Date: Mon, 20 Oct 2014 08:39:40 +0000
Message-ID: <4599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4599
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `environment.etc."os-release".text`, whatever text you put inside of it prepends the text to `/etc/os-release` instead of replacing the text. Is this correct behaviour?

That must mean that this part https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/version.nix#L58-L69 is running afterwards?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4599
