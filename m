From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Thu, 08 Nov 2018 14:19:32 +0000
Message-ID: <49676.rc231903782@nixpkgs.nixlore.dev>
In-Reply-To: <49676.patch.54609c7f20e2@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev> <49676.patch.54609c7f20e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#discussion_r231903782
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1zqzhg8nqdqjx0sjrsrs9bpyiaqqlyihqhhy2ijrpp62x9rjllga";
> +
> +  };
> +
> +  propogatedBuildInputs = [ six enum34 ] + lib.optional withTensorflow tensorflow;

this should be `++`.
`lib.optional` does basically the following: `cond: a: if cond then [ a ] else []`.
