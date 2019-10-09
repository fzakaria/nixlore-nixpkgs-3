From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Wed, 09 Oct 2019 19:29:11 +0000
Message-ID: <70352.c540153562@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-540153562
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, with the path to the nix store. I always tried `nix path-info -S systemd`. The closure size becomes `147.0M`, so round about `+35M`.
While testing, I found out that there is an issue with direct calls to `gpg` and `tar` in the import code, though that should be fixed in the next push.
