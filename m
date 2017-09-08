From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firehol: init at 3.1.4, iprange: init at 1.0.3
Date: Fri, 08 Sep 2017 18:03:31 +0000
Message-ID: <29125.rc137853689@nixpkgs.nixlore.dev>
In-Reply-To: <29125.patch.f84a8fb6050c@nixpkgs.nixlore.dev>
References: <29125@nixpkgs.nixlore.dev> <29125.patch.f84a8fb6050c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29125#discussion_r137853689
X-GitHub-Login: Mic92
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

Is this ping command used at any point without root? If, yes we have to point at `/run/wrappers/bin/ping` to run the setuid version of it.
