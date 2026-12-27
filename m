From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc: Deterministic NixOS rw-etc mount ordering
Date: Sun, 27 Dec 2026 14:46:58 +0000
Message-ID: <570131.rc5066851743@nixpkgs.nixlore.dev>
In-Reply-To: <570131.rc5063944008@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev> <570131.rc5063944008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131#discussion_r5066851743
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227144658.VXkjeaOnU3Qh_BvoF0rO8jkbTyoKRtSILt0MvLkIjmc@z>

> diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
> @@ -164,5 +179,19 @@
>          machine.wait_for_unit("multi-user.target")
>          machine.fail("getfattr -h -n trusted.overlay.opaque /.rw-etc/upper/pam.d")
>          machine.succeed("test -e /etc/pam.d/login")
> +
> +      with subtest("upperdir uses the separately mounted /.rw-etc"):
> +        separateRwEtc.wait_for_unit("etc.mount")

Good point. Went and removed this. Thanks 👍
