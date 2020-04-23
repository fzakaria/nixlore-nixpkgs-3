From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: init at 0.8.252
Date: Thu, 23 Apr 2020 02:38:56 +0000
Message-ID: <85553.rc413466216@nixpkgs.nixlore.dev>
In-Reply-To: <85553.patch.3e7edbf62c2b@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev> <85553.patch.3e7edbf62c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553#discussion_r413466216
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcyaml/default.nix b/pkgs/development/libraries/libcyaml/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "0h5ydyqdl8kzh526np3jsi0pm7ks16nh1hjkdsjcd6pacw7y6i6z";
> +  };
> +
> +  buildInputs = [
> +    libyaml
> +  ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];

* Use `makeFlags` in case the prefix is hardcoded into the files.
* Placeholders are more predictable than make interpolation.

```suggestion
  makeFlags = [ "PREFIX=${placeholder "out"}" ];
```
