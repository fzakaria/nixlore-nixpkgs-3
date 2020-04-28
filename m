From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libpsm2: init at 11.2.156
Date: Tue, 28 Apr 2020 08:56:29 +0000
Message-ID: <85920.rc416446671@nixpkgs.nixlore.dev>
In-Reply-To: <85920.patch.e243bdfb9cd0@nixpkgs.nixlore.dev>
References: <85920@nixpkgs.nixlore.dev> <85920.patch.e243bdfb9cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85920#discussion_r416446671
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libpsm2/default.nix b/pkgs/os-specific/linux/libpsm2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/usr/* $out
> +    rmdir $out/usr
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/intel/opa-psm2;

[All URLs are quoted now](https://github.com/NixOS/rfcs/blob/master/rfcs/0045-deprecate-url-syntax.md)
```suggestion
    homepage = "https://github.com/intel/opa-psm2";
```
