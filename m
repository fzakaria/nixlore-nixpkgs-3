From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parted: 3.2 -> 3.3
Date: Fri, 06 Dec 2019 19:00:37 +0000
Message-ID: <74380.c562696717@nixpkgs.nixlore.dev>
In-Reply-To: <74380@nixpkgs.nixlore.dev>
References: <74380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74380#issuecomment-562696717
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I succeeded building this commit with musl using
```
nix-build -E '(import <nixpkgs> {}).pkgsMusl.parted.override { lvm2 = null; }'
```
(With the `lvm2` dep, `lvm2 -> systemd -> libmicrohttpd -> gnutls` fails to build.)

I also succeded building it non-musl on top of `staging`.
