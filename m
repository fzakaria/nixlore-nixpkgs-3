From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: init at v1.4.5
Date: Wed, 04 Jul 2018 01:30:31 +0000
Message-ID: <42103.r134211906@nixpkgs.nixlore.dev>
In-Reply-To: <42103@nixpkgs.nixlore.dev>
References: <42103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42103#pullrequestreview-134211906
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ah, I figured it out, it apparently uses dlopen to find the library files: https://github.com/wacossusca34/glava/blob/ebade264ea1855afe88421ccc3ec22fc835696dc/glx_wcb.c#L191-L192

To make this work, you need to add `patchelf --set-rpath "${makeLibraryPath [ libGL ]}"` in `postFixup`. Pretty sure at least. Or you could patch the source directly.

(Having applied the bad fix for now), the next error I get is when running `glava --copy-config`, because it expects the default config to be in `/etc/xdg/glava`, but it's really in `/nix/store/<hash>-glava/etc/xdg/glava`. You can use `substituteInPlace` to patch this: https://github.com/wacossusca34/glava/blob/ebade264ea1855afe88421ccc3ec22fc835696dc/glava.c#L57
