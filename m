From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: can't find frei0r-plugins (and other missing dependencies)
Date: Sat, 13 Jul 2019 12:23:55 +0000
Message-ID: <29614.c511118058@nixpkgs.nixlore.dev>
In-Reply-To: <29614@nixpkgs.nixlore.dev>
References: <29614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29614#issuecomment-511118058
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what I used to override the kdenlive package (thanks @jtojnar!).

```
   nixpkgs.config.packageOverrides = pkgs: {
     kdenlive = pkgs.kdenlive.overrideAttrs (oldAttrs: rec {
         postInstall = ''
          wrapProgram $out/bin/kdenlive --prefix FREI0R_PATH : ${pkgs.frei0r}/lib/frei0r-1
        '';
        nativeBuildInputs = oldAttrs.nativeBuildInputs or [] ++ [ pkgs.makeWrapper ];
     });
   };
```

I still have an issue though where I seem to be missing a bunch of rendering profiles - I have no 'lossy' profiles to render to. 

![2019-07-13-12:20:23](https://user-images.githubusercontent.com/1499652/61171568-08d77d80-a569-11e9-8ee6-b15d77c6878e.jpeg)
