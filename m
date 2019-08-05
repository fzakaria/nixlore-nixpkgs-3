From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kops: restructure package to maintain multiple versions in the future
Date: Mon, 05 Aug 2019 13:11:55 +0000
Message-ID: <64242.rc310596766@nixpkgs.nixlore.dev>
In-Reply-To: <64242.patch.48395480f77c@nixpkgs.nixlore.dev>
References: <64242@nixpkgs.nixlore.dev> <64242.patch.48395480f77c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64242#discussion_r310596766
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
> @@ -1,44 +1,54 @@
> [...]
> +          description = "Easiest way to get a production Kubernetes up and running";
> +          homepage = https://github.com/kubernetes/kops;
> +          license = licenses.asl20;
> +          maintainers = with maintainers; [offline zimbatm];
> +          platforms = platforms.unix;
> +        };
> +      } // attrs');
> +in {

it would be nice to expose the generic builder as `mkKops` in case the user wants to maintain their own version.
