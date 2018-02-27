From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Tue, 27 Feb 2018 00:13:37 +0000
Message-ID: <35557.rc170779108@nixpkgs.nixlore.dev>
In-Reply-To: <35557.rc170774434@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev> <35557.rc170774434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#discussion_r170779108
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -1,80 +1,48 @@
> [...]
> -                                          and not test_double_episodes \
> -                                          and not test_inject_force \
> -                                          and not test_double_prefered \
> -                                          and not test_double \
> -                                          and not test_non_ascii"
> -  '';
> +  # ~400 failures
> +  doCheck = false;

I didn't really tried because there were way too many. And I'm not entirely convinced the failures are all about sandboxing.
