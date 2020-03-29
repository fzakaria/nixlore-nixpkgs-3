From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Sun, 29 Mar 2020 20:27:51 +0000
Message-ID: <78648.c605695857@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#issuecomment-605695857
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be worth mentioning that the following actually works :
```nix
users.users.<user>.createHome = false;
security.pam.services.login.makeHomeDir = true;
security.pam.services.sddm.makeHomeDir = true;
security.pam.makeHomeDir.skelDirectory = "${./user-skeleton}";
```
This enables users to create NixOS live media without a `/etc/skel` directory.
