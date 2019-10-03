From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SPAdes: init at 3.13.1
Date: Thu, 03 Oct 2019 08:55:58 +0000
Message-ID: <63082.rc330930194@nixpkgs.nixlore.dev>
In-Reply-To: <63082.patch.69e480b36c1c@nixpkgs.nixlore.dev>
References: <63082@nixpkgs.nixlore.dev> <63082.patch.69e480b36c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63082#discussion_r330930194
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/spades/default.nix b/pkgs/applications/science/biology/spades/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [ zlib bzip2 ];
> +
> +  doCheck = true;
> +
> +  postUnpack = ''
> +    sourceRoot=''${sourceRoot}/src
> +    echo Source root reset to ''${sourceRoot}
> +  '';

Another way of doing this would be:
```suggestion
  sourceRoot = "${pname}-${version}/src";
```

EDIT: this should replace the whole postUnpack phase, GitHub doesn't seem to understand that.
