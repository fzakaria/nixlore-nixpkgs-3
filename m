From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Fri, 27 Dec 2019 18:34:21 +0000
Message-ID: <76185.rc361721930@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361368877@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361368877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361721930
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "medusalix";
> +    repo = "xow";
> +    rev = "v${version}";
> +    sha256 = "03ajal91xi52svzy621aa4jcdf0vj4pqd52kljam0wryrlmcpbr3";
> +  };
> +

Yes. This is usually done by having `foo.service: foo.service.in` target and creating `foo.service` from `foo.service.in` by replacing the template values. Though, usually, the value to replace is set in configure step with Autotools.
