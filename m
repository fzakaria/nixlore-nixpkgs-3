From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 3.1.0 -> 3.3.1
Date: Sun, 20 Oct 2019 20:04:04 +0000
Message-ID: <71453.rc336794630@nixpkgs.nixlore.dev>
In-Reply-To: <71453.patch.d012adcea251@nixpkgs.nixlore.dev>
References: <71453@nixpkgs.nixlore.dev> <71453.patch.d012adcea251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71453#discussion_r336794630
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -1,29 +1,29 @@
> [...]
> +  # rev is the 3.3.1 commit, mainly for kustomize version command output
> +  rev = "f2ac5a2d0df13c047fb20cbc12ef1a3b41ce2dad";
>  
> -  goPackagePath = "sigs.k8s.io/kustomize";
> -  subPackages = [ "cmd/kustomize" ];
> -
> -  buildFlagsArray = let t = "${goPackagePath}/v3/pkg/commands/misc"; in ''
> +  buildFlagsArray = let t = "sigs.k8s.iokustomize/v3/provenance"; in ''

@jonringer sorry there is a typo. I can't write when I'm outside of my editor... My bad, sorry.

```suggestion
  buildFlagsArray = let t = "sigs.k8s.io/kustomize/v3/provenance"; in ''
```
