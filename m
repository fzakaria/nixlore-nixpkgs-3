From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Tue, 26 May 2020 16:48:12 +0000
Message-ID: <73795.c634144411@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-634144411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickHu Number of reverse dependencies is not a problem at all, the stability and backwards compatibility are.

2.13.92 is an unstable version but if it is good enough for Arch, it should probably work for us too.

The worse issue is the compatibility so that people on stable NixOS can still use programs from unstable package set and vice versa.

Someone will need to figure out what does this upgrade mean for fontconfig cache and configuration, see https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-555810414 and https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-557705533.

Possibly, we might need to not fallback to `/etc/fontconfig` in [`config-compat.patch`](https://github.com/NixOS/nixpkgs/blob/72066757c8bd31cc592914cb944f8d7da569d741/pkgs/development/libraries/fontconfig/config-compat.patch) and always use versioned path. Similar action might need to be considered for cache.
