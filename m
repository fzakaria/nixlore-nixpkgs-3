From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: Clarify that limits.conf doesn't apply to systemd services.
Date: Thu, 10 May 2018 07:42:05 +0000
Message-ID: <40267.rc187261833@nixpkgs.nixlore.dev>
In-Reply-To: <40267.patch.64e28e9c1479@nixpkgs.nixlore.dev>
References: <40267@nixpkgs.nixlore.dev> <40267.patch.64e28e9c1479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40267#discussion_r187261833
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/coredump.nix b/nixos/modules/system/boot/coredump.nix
> @@ -15,8 +15,11 @@ with lib;
>            Enables storing core dumps in systemd.
>            Note that this alone is not enough to enable core dumps. The maximum
>            file size for core dumps must be specified in limits.conf as well. See
> -          <option>security.pam.loginLimits</option> as well as the limits.conf(5)
> -          man page.
> +          <option>security.pam.loginLimits</option> and the limits.conf(5)
> +          man page (these specify the core dump limits for user login sessions)
> +          and <option>systemd.extraConfig</option> (where you can specify

> where e.g. ... can be specified

to avoid the use of "you".
