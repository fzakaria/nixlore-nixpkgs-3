From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qcad: init at v3.24.2.1
Date: Tue, 07 Apr 2020 21:12:08 +0000
Message-ID: <81209.rc405115968@nixpkgs.nixlore.dev>
In-Reply-To: <81209.patch.1e44e651e7b3@nixpkgs.nixlore.dev>
References: <81209@nixpkgs.nixlore.dev> <81209.patch.1e44e651e7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81209#discussion_r405115968
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "qcad";
> +    repo = "qcad";
> +    rev = version;
> +    sha256 = "1g295gljq051x09f4d8k586bkg3vs8z22dn3rxj6xrm6803z8zw2";
> +  };
> +

I am no qt packaging expert but I think that something like that is needed as well:
```suggestion
nativeBuildInputs = [ qt5.wrapQtAppsHook ];
```
