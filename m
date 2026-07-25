From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eca: init at 0.173.1
Date: Sat, 25 Jul 2026 15:37:30 +0000
Message-ID: <479537.rc3650434658@nixpkgs.nixlore.dev>
In-Reply-To: <479537.patch.c4b821176adf@nixpkgs.nixlore.dev>
References: <479537@nixpkgs.nixlore.dev> <479537.patch.c4b821176adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479537#discussion_r3650434658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260725153730.UFFiuF8vrDnddpQJDRjlJNd-slAkJwboKPD5wvfl9Vg@z>

> diff --git a/pkgs/by-name/ec/eca/package.nix b/pkgs/by-name/ec/eca/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "AI pair programming capabilities agnostic of editor";
> +    homepage = "https://eca.dev";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ crimeminister ];
> +    platforms = platforms.unix;

```suggestion
  meta = {
    description = "AI pair programming capabilities agnostic of editor";
    homepage = "https://eca.dev";
    license = licenses.asl20;
    maintainers = with lib.maintainers; [ crimeminister ];
    platforms = lib.platforms.unix;
```
