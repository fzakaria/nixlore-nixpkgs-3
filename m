From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.python-fontconfig: init at 0.5.1
Date: Thu, 19 Oct 2017 14:45:17 +0000
Message-ID: <30576.c337930933@nixpkgs.nixlore.dev>
In-Reply-To: <30576@nixpkgs.nixlore.dev>
References: <30576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30576#issuecomment-337930933
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set up a cache with
```
    fontsConf = pkgs.makeFontsCache {
      fontDirectories = [
        "${pkgs.ghostscript}/share/ghostscript/fonts"
      ];
    };
```
and
```
export FONTCONFIG_FILE=${fontsConf}
```
or just disable the test.
