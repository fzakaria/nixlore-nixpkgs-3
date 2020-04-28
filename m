From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmtool: Init at 0.20200424
Date: Tue, 28 Apr 2020 10:05:48 +0000
Message-ID: <86174.rc416491040@nixpkgs.nixlore.dev>
In-Reply-To: <86174.patch.1b1fb1bf2c42@nixpkgs.nixlore.dev>
References: <86174@nixpkgs.nixlore.dev> <86174.patch.1b1fb1bf2c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86174#discussion_r416491040
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "git://git.kernel.org/pub/scm/linux/kernel/git/will/${pname}.git";
> +    rev = "c0c45eed4f3fb799764979dec5cfb399071d6916";
> +    sha256 = "0ir6aqvipss145r85324nw84k4ilzxa2rsa1wr5303p1h6gs0qkk";
> +  };
> +
> +  makeFlags = [ "DESTDIR=$(out)" "prefix=/" ];

I assume it tries to install something outside of `prefix`? We usually we should avoid `prefix=` as it can lead to wrong references within the package.
