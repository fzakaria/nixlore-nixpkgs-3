From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xygrib: init at 1.2.6.1
Date: Sun, 21 Jul 2019 19:34:28 +0000
Message-ID: <65085.rc305632588@nixpkgs.nixlore.dev>
In-Reply-To: <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
References: <65085@nixpkgs.nixlore.dev> <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65085#discussion_r305632588
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xygrib/default.nix b/pkgs/applications/misc/xygrib/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir $out/bin
> +    ln -s $out/XyGrib/XyGrib $out/bin/XyGrib
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://opengribs.org;

Hint: We're probably going to deprecate unquoted URL syntax with RFC 45.
```suggestion
    homepage = "https://opengribs.org";
```
