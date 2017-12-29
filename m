From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spl/zfs broken by 4.14.9 kernel bump
Date: Fri, 29 Dec 2017 13:14:57 +0000
Message-ID: <33164.c354444582@nixpkgs.nixlore.dev>
In-Reply-To: <33164@nixpkgs.nixlore.dev>
References: <33164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33164#issuecomment-354444582
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a discussion with @Mic92 and @adisbladis (?) about that.

It seems that with the introduction of the `libelf` Dependency on the kernel build we also have to start propagating `libelf` as `propagatedBuildInput` into all modules that depend on that.

I'm currently verifying that and will try to provide a PR later today.
