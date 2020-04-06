From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: additional dictionaries for wps-office
Date: Mon, 06 Apr 2020 09:51:50 +0000
Message-ID: <84327.c609693181@nixpkgs.nixlore.dev>
In-Reply-To: <84327@nixpkgs.nixlore.dev>
References: <84327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84327#issuecomment-609693181
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the help of msteen I've found an alternative:

```
  wpsoffice = let dict = builtins.fetchurl { url = "https://github.com/wps-community/wps_community_website/raw/master/root/download/dicts/en_GB.zip"; sha256 = "0056c14xjx7zz90cla4xajr6qznlim4lnr22cp3gfiqkvm32dzx0"; };
   in fork.wpsoffice.overrideAttrs (attrs: {
        installPhase = attrs.installPhase + ''
           ${super.unzip}/bin/unzip ${dict} -d $out/opt/kingsoft/wps-office/office6/dicts/spellcheck
        '';
    });
```

Thanks for trying to help though, I do appreciate it. :)
