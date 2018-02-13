From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 13:06:22 +0000
Message-ID: <34916.c365261154@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365261154
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your heroic efforts.  In an attempt to help I asked on IRC and @lheckemann was kind enough to try with latest Nix/NixOS.  I believe he found that --check failed at least sometimes but that it still used /bin/sh not the bootstrap shell as I'm experiencing.

Meanwhile I'm still observing this behavior, currently using:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.2, NixOS, 18.03.git.9b080c3 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0pre5889_c287d731`
 - channels(will): `"allvm, nixos-1609-16.09.1943.25f4906da6, unstable-18.03pre127302.e860b651d6e"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

I'm really not sure why I'd be seeing different behavior than you guys, but if no one else can reproduce ("until" they can) then that's good news for everyone :).  Well, except me since I'm not sure I'll be able to let this go until I sort out what's going on.
