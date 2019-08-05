From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kops: restructure package to maintain multiple versions in the future
Date: Mon, 05 Aug 2019 13:10:58 +0000
Message-ID: <64242.rc310596369@nixpkgs.nixlore.dev>
In-Reply-To: <64242.patch.48395480f77c@nixpkgs.nixlore.dev>
References: <64242@nixpkgs.nixlore.dev> <64242.patch.48395480f77c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64242#discussion_r310596369
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
> @@ -1,44 +1,54 @@
> [...]
> +          homepage = https://github.com/kubernetes/kops;
> +          license = licenses.asl20;
> +          maintainers = with maintainers; [offline zimbatm];
> +          platforms = platforms.unix;
> +        };
> +      } // attrs');
> +in {
> +  kops_1_12 = (generic {

the parenthesis is not needed here
```suggestion
  kops_1_12 = generic {
```
