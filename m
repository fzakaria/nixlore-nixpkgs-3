From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix kernel configuration merge
Date: Sat, 11 Apr 2020 12:12:40 +0000
Message-ID: <84032.c612406799@nixpkgs.nixlore.dev>
In-Reply-To: <84032@nixpkgs.nixlore.dev>
References: <84032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84032#issuecomment-612406799
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning for INET_TCP_DIAG already occurs on nixos-unstable. The way I see it, it should have triggered an error (and now would thanks to this PR, I changed the config to `INET_TCP_DIAG = option module;` to keep it working).
The config `INET_TCP_DIAG = module;` fails because the kernel never asks for the setting and defaults to `yes` (probably because `INET_DIAG   = yes;` and some TCP setting is builtin).
I've removed the entry in pkgs/os-specific/linux/kernel/common-config.nix due to your comment since it was not respected anyway. If someone really wants INET_TCP_DIAG as a module, He or I can tweak it (cc @ivan from https://github.com/NixOS/nixpkgs/pull/69388 ).
