From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions for programs.ssh.askPassword in plasma5 and seahorse
Date: Fri, 22 Oct 2021 11:28:35 +0000
Message-ID: <75867.c949542936@nixpkgs.nixlore.dev>
In-Reply-To: <75867@nixpkgs.nixlore.dev>
References: <75867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-949542936
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone reading this in Oct 2022, the correct override is now:
```
  programs.ssh.askPassword = pkgs.lib.mkForce "${pkgs.ksshaskpass.out}/bin/ksshaskpass";
```
(ksshaskpass was moved out of plasma5 it appears)
