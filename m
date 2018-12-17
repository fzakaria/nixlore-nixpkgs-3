From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Mon, 17 Dec 2018 16:51:44 +0000
Message-ID: <51796.rc242227847@nixpkgs.nixlore.dev>
In-Reply-To: <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r242227847
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dsview/default.nix b/pkgs/applications/science/electronics/dsview/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/DSView --suffix QT_PLUGIN_PATH : \
> +      ${qtbase.bin}/${qtbase.qtPluginPrefix}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "DSView is an GUI program for supporting various instruments from DreamSourceLab, including logic analyzer, oscilloscope, etc";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes says about `meta.description`:

> For brevity, don’t repeat the name of package — just describe what it does.

```suggestion
    description = "A GUI program for supporting various instruments from DreamSourceLab, including logic analyzer, oscilloscope, etc";
```
