From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Thu, 03 Dec 2026 16:42:53 +0000
Message-ID: <513364.rc4788061578@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc4721777920@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc4721777920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r4788061578
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203164253.fBPX5F-SpnqQT9vleXwMLX0lmaWXys_EmaLjLQJ4JC4@z>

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

Unfortunately, we can not: the patch does not cleanly apply. I had to backport it.
