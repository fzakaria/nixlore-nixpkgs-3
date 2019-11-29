From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patool: init at 1.12
Date: Fri, 29 Nov 2019 16:59:44 +0000
Message-ID: <73209.rc352206732@nixpkgs.nixlore.dev>
In-Reply-To: <73209.rc344896775@nixpkgs.nixlore.dev>
References: <73209@nixpkgs.nixlore.dev> <73209.rc344896775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73209#discussion_r352206732
X-GitHub-Login: marius851000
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

Many of those error doesn't seem to be caused by missing package: I think that is rather because there should the tests/data folder, that doesn't (for any reason) doesn't exist. They should be removed when updating to pip, as they are present in the github repo.
