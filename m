From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firehol: init at 3.1.4, iprange: init at 1.0.3
Date: Wed, 13 Sep 2017 10:42:51 +0000
Message-ID: <29125.rc138584466@nixpkgs.nixlore.dev>
In-Reply-To: <29125.rc137853689@nixpkgs.nixlore.dev>
References: <29125@nixpkgs.nixlore.dev> <29125.rc137853689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29125#discussion_r138584466
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firehol/default.nix b/pkgs/applications/networking/firehol/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      +        #        ac_cv_ping_6_opt=yes
> +      +        #    fi
> +      +        #    cat conftest.out >&AS_MESSAGE_LOG_FD
> +      +        #    rm -f conftest.out
> +      +        #fi
> +           ])
> +
> +           AS_IF([test "x$ac_cv_ping_6_opt" = "xyes"],[

Why should the *old* `ping6` be preferred over the newer `ping`-version with the `-6`-flag? Fire{HOL,QOS} seems to work fine with the given `ping`-command because it must be run as root.
Edit: I'll change the `ping`-executable with the one at `/run/wrappers/bin/ping`.
