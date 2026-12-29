From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] openssh: clean up and move to by-name
Date: Tue, 29 Dec 2026 21:23:24 +0000
Message-ID: <608718.rc5091292681@nixpkgs.nixlore.dev>
In-Reply-To: <608718.patch.ef3c0d97ef8d@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev> <608718.patch.ef3c0d97ef8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#discussion_r5091292681
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229212324.nA-ERvfgFoYVfc6VzMHoH0y6UJL1d_wjkCDBMzBSKiM@z>

> diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
> @@ -29,7 +29,7 @@
>    pkg-config,
>    pam,
>    libredirect,
> -  etcDir ? null,
> +  etcDir ? "/etc/ssh",
>    withKerberos ? false,
>    withLdns ? false,

One recommendation from #608642 was to rename this to `withExperimentalLdns` to accurately reflect its status as a feature (see also, #571725).
