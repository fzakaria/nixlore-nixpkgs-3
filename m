From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firehol: init at 3.1.4, iprange: init at 1.0.3
Date: Sat, 09 Sep 2017 10:10:03 +0000
Message-ID: <29125.rc137923214@nixpkgs.nixlore.dev>
In-Reply-To: <29125.rc137853689@nixpkgs.nixlore.dev>
References: <29125@nixpkgs.nixlore.dev> <29125.rc137853689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29125#discussion_r137923214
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

what I mean to say, if you just let autotools detect `ping` it will take the ping from the nix store. This ping has no `setuid` bit set, so it will be only usable by root. Now the question is, if this ever a problem from this application.
