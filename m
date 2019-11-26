From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.owl: init at 0.7.1
Date: Tue, 26 Nov 2019 16:40:30 +0000
Message-ID: <74274.rc350856824@nixpkgs.nixlore.dev>
In-Reply-To: <74274.patch.ee263542170a@nixpkgs.nixlore.dev>
References: <74274@nixpkgs.nixlore.dev> <74274.patch.ee263542170a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74274#discussion_r350856824
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/eigen/default.nix b/pkgs/development/ocaml-modules/eigen/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "1bn4sgnrdq065xnbkzjh2fpkbnix1h2nnzb2qjbz67pcbls17c1n";
> +  };
> +
> +  propagatedBuildInputs = [ ctypes ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Minimal/incomplete Ocaml interface to Eigen3, mostly for Owl";
> +    homepage = "https://github.com/${owner}/${pname}";

```suggestion
    inherit (src.meta) homepage;
```
