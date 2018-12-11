From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Tue, 11 Dec 2018 23:09:38 +0000
Message-ID: <51796.rc240826878@nixpkgs.nixlore.dev>
In-Reply-To: <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r240826878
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
> +    description = "DSView is an GUI programe for supporting various instruments from DreamSourceLab, including logic analyzer, oscilloscope, etc. DSView is based on sigrok project.";

```suggestion
    description = "DSView is an GUI program for supporting various instruments from DreamSourceLab, including logic analyzer, oscilloscope, etc";
```
