From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer builds derivations on host store
Date: Mon, 13 Nov 2017 16:04:02 +0000
Message-ID: <27307.c343966246@nixpkgs.nixlore.dev>
In-Reply-To: <27307@nixpkgs.nixlore.dev>
References: <27307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27307#issuecomment-343966246
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the idea to use nixUnstable in `nixos-install` should deserve some thought:
- the Nix db should be backwards compatible, so no issues when running nix 1.11 after reboot
- no need to write extra code, when it can be done in several 1.12 commands
- battle test on fresh users. This is debatable though, but `nixos-unstable` users are warned about possible hiccups
