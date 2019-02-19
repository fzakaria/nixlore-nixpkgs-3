From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hetzner-kube: 0.3.1 -> 0.3.2rc1
Date: Tue, 19 Feb 2019 21:23:46 +0000
Message-ID: <55403.rc258235470@nixpkgs.nixlore.dev>
In-Reply-To: <55403.patch.3c3ccaed81e0@nixpkgs.nixlore.dev>
References: <55403@nixpkgs.nixlore.dev> <55403.patch.3c3ccaed81e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55403#discussion_r258235470
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hetzner-kube/default.nix b/pkgs/applications/networking/cluster/hetzner-kube/default.nix
> @@ -1,18 +1,19 @@
> [...]
> +buildGoPackage rec {
>    name = "hetzner-kube-${version}";
> +  version = "0.3.2-rc1";
>  
>    src = fetchFromGitHub {
>      owner = "xetys";
>      repo = "hetzner-kube";
>      rev = "${version}";

```suggestion
    rev = version;
```
