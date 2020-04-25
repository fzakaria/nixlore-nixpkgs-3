From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmerfem: init at release-8.4
Date: Sat, 25 Apr 2020 18:54:55 +0000
Message-ID: <85962.rc415121631@nixpkgs.nixlore.dev>
In-Reply-To: <85962.patch.5bab60c3942f@nixpkgs.nixlore.dev>
References: <85962@nixpkgs.nixlore.dev> <85962.patch.5bab60c3942f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85962#discussion_r415121631
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "elmerfem";
> +
> +    rev = "release-${version}";
> +    sha256 = "0vk31lplxlng173q8jjcpbyj1gaf98jvkqjvi9077d1nslya7vpm";
> +    #rev = "b2a9134a9d3d883f733f5053e5db317b24211db2";
> +    #sha256 = "0xgrpa1016rdq8qch8rhs91k9zrk3dh86rg14cz505x4ni5g4488";
> +  };
> +

src usually comes after version, hardening is usually after src
```suggestion
  src = fetchFromGitHub {
    owner = "elmercsc";
    repo = "elmerfem";

    rev = "release-${version}";
    sha256 = "0vk31lplxlng173q8jjcpbyj1gaf98jvkqjvi9077d1nslya7vpm";
    #rev = "b2a9134a9d3d883f733f5053e5db317b24211db2";
    #sha256 = "0xgrpa1016rdq8qch8rhs91k9zrk3dh86rg14cz505x4ni5g4488";
  };
  
  hardeningDisable = [ "format" ];
```
