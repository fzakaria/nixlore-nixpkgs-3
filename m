From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Wed, 20 Sep 2017 18:28:46 +0000
Message-ID: <24172.c330940187@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-330940187
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are two separated problems:

- `getty@tty1.service` and `gdm` competing over `tty1` (Where I think the solution with `conflicts` does not co-operate well with `nixos-rebuild switch`.
- GDM running X server as non root  and default access rights only for root for nvidia devices in `/dev`. Access rights should be setup by distribution according by Nvidia's docs.

I am running GDM on tty7 (and no conflicts for `getty@tty1`)  and using [this](https://github.com/NixOS/nixpkgs/pull/25621/commits/6a7336ffd7d270e1b7098f9dcc7dba5c44346927) to fixup access rights for some months without any problem.
