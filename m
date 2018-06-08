From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpd: Add patch to allow getpid syscall in seccomp filter.
Date: Fri, 08 Jun 2018 07:12:20 +0000
Message-ID: <24573.rc193970565@nixpkgs.nixlore.dev>
In-Reply-To: <24573.rc109319490@nixpkgs.nixlore.dev>
References: <24573@nixpkgs.nixlore.dev> <24573.rc109319490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24573#discussion_r193970565
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntp/default.nix b/pkgs/tools/networking/ntp/default.nix
> @@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
>      sha256 = "0whbyf82lrczbri4adbsa4hg1ppfa6c7qcj7nhjwdfp1g1vjh95p";
>    };
>  
> +  # The hardcoded list of allowed system calls for seccomp is
> +  # insufficient for NixOS, add more to make it work (issue #21136).
> +  patches = [ ./seccomp.patch ];

I still think a blacklist is better. There is a whole class of *at system calls that might be used instead of their pendants by libc.
