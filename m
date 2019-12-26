From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Thu, 26 Dec 2019 05:04:06 +0000
Message-ID: <76185.rc361368552@nixpkgs.nixlore.dev>
In-Reply-To: <76185.patch.0f642136c945@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.patch.0f642136c945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361368552
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "medusalix";
> +    repo = "xow";
> +    rev = "v${version}";
> +    sha256 = "03ajal91xi52svzy621aa4jcdf0vj4pqd52kljam0wryrlmcpbr3";
> +  };
> +
> +  makeFlags = "BUILD=RELEASE";

```suggestion
  makeFlags = [
    "INSTALL_PATH=${placeholder ''out''}/bin"
    "SERVICE_PATH=${placeholder ''out''}/lib/systemd/user"
    "BUILD=RELEASE"
  ];
```

will allow you to use the default `installPhase`.
