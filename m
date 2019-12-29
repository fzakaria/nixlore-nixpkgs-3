From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Fix safe path for cross
Date: Sun, 29 Dec 2019 13:23:39 +0000
Message-ID: <74806.c569505246@nixpkgs.nixlore.dev>
In-Reply-To: <74806@nixpkgs.nixlore.dev>
References: <74806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74806#issuecomment-569505246
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 this broke:
```
nix-shell -p pkgsCross.aarch64-android-prebuilt.hello
```

Error is:
```
error: attribute 'lib' missing, at /home/bastian/projects/nixos/nixos-config/nixpkgs/pkgs/development/tools/misc/gdb/default.nix:15:4
```
