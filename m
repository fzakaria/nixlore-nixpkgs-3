From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disper: 0.3.1 -> 0.3.1.1
Date: Sun, 04 Aug 2019 11:30:27 +0000
Message-ID: <65855.rc310382851@nixpkgs.nixlore.dev>
In-Reply-To: <65855.patch.ab9294b6ed6d@nixpkgs.nixlore.dev>
References: <65855@nixpkgs.nixlore.dev> <65855.patch.ab9294b6ed6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65855#discussion_r310382851
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/disper/default.nix b/pkgs/tools/misc/disper/default.nix
> @@ -1,9 +1,17 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "apeyser";
> +    repo = pname;
> +    rev = "${pname}-${version}";
> +    sha256 = "1kl4py26n95q0690npy5mc95cv1cyfvh6kxn8rvk62gb8scwg9zn";
> +  };
> +
> +  buildInputs = [ python makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
  buildInputs = [ python ];
```

Even though this is not part of your change, could you please move `makeWrapper` to `nativeBuildInputs`? (1)
Otherwise this looks good and also works fine :+1:


(1): https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies
