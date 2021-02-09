From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lvm2: cleanup & fix eval error when systemd=null
Date: Tue, 09 Feb 2021 02:44:35 +0000
Message-ID: <62660.c775615718@nixpkgs.nixlore.dev>
In-Reply-To: <62660@nixpkgs.nixlore.dev>
References: <62660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62660#issuecomment-775615718
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm How do you use this / for what? (I'm looking into building `pkgsStatic.parted` which depends on `lvm2` so just checking if you already did something like that.)

**Edit:** This works:

https://github.com/nh2/parted/releases/tag/v3.3
```sh
nix-build -E '(import <nixpkgs> {}).pkgsStatic.parted.override { lvm2 = null; }'
```
