From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyradio: init at 0.8.7.1
Date: Mon, 02 Mar 2020 07:33:47 +0000
Message-ID: <81487.rc386232315@nixpkgs.nixlore.dev>
In-Reply-To: <81487.patch.c669ea8c4a87@nixpkgs.nixlore.dev>
References: <81487@nixpkgs.nixlore.dev> <81487.patch.c669ea8c4a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81487#discussion_r386232315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/pyradio/default.nix b/pkgs/applications/radio/pyradio/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "coderholic";
> +    repo = "pyradio";
> +    rev = version;
> +    sha256 = "1f1dch5vrx2armrff19rh9gpqydspn3nvzc9p9j2jfi6gsxhppyb";
> +  };
> +
> +  doCheck = false;

better than nothing
```suggestion
  checkPhase = ''
    $out/bin/pyradio --help
  '';
```
