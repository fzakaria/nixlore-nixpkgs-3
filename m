From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patool: init at 1.12
Date: Mon, 11 Nov 2019 20:31:27 +0000
Message-ID: <73209.rc344896775@nixpkgs.nixlore.dev>
In-Reply-To: <73209.patch.c94ed8e835ea@nixpkgs.nixlore.dev>
References: <73209@nixpkgs.nixlore.dev> <73209.patch.c94ed8e835ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73209#discussion_r344896775
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/patool/default.nix b/pkgs/tools/archivers/patool/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "1.12";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "15qhrc2fl82pyp9w5s2s7d5cihm0zi988qpmysyfsfz1pzw0q673";
> +  };
> +
> +  doCheck = false;

this is a last resort, please check out source if the pypi doesn't have tests in it, and if neither have tests, then please give a comment saying so
