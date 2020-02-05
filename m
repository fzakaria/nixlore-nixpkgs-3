From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Wed, 05 Feb 2020 22:36:32 +0000
Message-ID: <79171.rc375547133@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r375547133
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gettext-tools/default.nix b/pkgs/development/tools/gettext-tools/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  ];
> +
> +  outputs = [ "out" "man" "doc" "info" ];
> +
> +  LDFLAGS = if stdenv.isSunOS then "-lm -lmd -lmp -luutil -lnvpair -lnsl -lidmap -lavl -lsec" else "";
> +
> +  configureFlags = [
> +     "--disable-csharp" "--with-xz" "--with-installed-libtextstyle"

```suggestion
     "--disable-csharp"
     "--with-xz"
     "--with-installed-libtextstyle"
```
