From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corerad: init at v0.1.4
Date: Thu, 02 Jan 2020 14:52:19 +0000
Message-ID: <76825.rc362499330@nixpkgs.nixlore.dev>
In-Reply-To: <76825.rc362495328@nixpkgs.nixlore.dev>
References: <76825@nixpkgs.nixlore.dev> <76825.rc362495328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76825#discussion_r362499330
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/corerad/default.nix b/pkgs/tools/networking/corerad/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mdlayher";
> +    repo = "corerad";
> +    rev = "v${version}";
> +    sha256 = "02zx8h298x4c5zgj25l8l9m8a2ygj2bafvzh7hj7c6qifir7pamb";
> +  };
> +
> +  modSha256 = "036b0cqj9ssmcjdvrxvibzchdc3cyxbj868fyv5z81b53xlqn3np";

Thanks. On my own 19.09 stable machine with the existing hash, I'm seeing:

```
[matt@routnerr-2:~/src/nixpkgs]$ nix-build -A corerad
/nix/store/1p9mx227m0yr8y9di48vca3fs6hbylar-corerad-0.1.1

[matt@routnerr-2:~/src/nixpkgs]$ ./result/bin/corerad -h
Usage of ./result/bin/corerad:
  -c string
        path to configuration file (default "corerad.toml")
  -init
        write out a default configuration file to "corerad.toml" and exit
```

I'm new to Nix and NixOS and am not sure what all is used to compute this hash. Would you mind sharing what you're doing?
