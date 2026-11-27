From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxcnc: module init
Date: Fri, 27 Nov 2026 16:39:00 +0000
Message-ID: <513364.rc4721777920@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r4721777920
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127163900.c_UwTkjdfDdhzguBloLmhueC5Ep0uhU9hO6koHNQTCw@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,395 @@
> [...]
> +
> +  patches = [
> +    ./fix-hardcoded-executable-paths.patch
> +
> +    # TODO remove on the next release after 2.9
> +    # Make LinuxCNC wait until spindle is at-speed also when the speed was set to 0 via `M5`.
> +    # See https://github.com/LinuxCNC/linuxcnc/pull/4160 for context.
> +    ./backport-pr4160-to-2.9.8.patch

Since the PR has been merged we can fetch the merged commit instead of vendoring it
