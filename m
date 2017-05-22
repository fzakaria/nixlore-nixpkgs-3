From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: Provide python bindings
Date: Mon, 22 May 2017 15:31:05 +0000
Message-ID: <25990.c303135133@nixpkgs.nixlore.dev>
In-Reply-To: <25990@nixpkgs.nixlore.dev>
References: <25990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25990#issuecomment-303135133
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, that's what is being done in libxml2Python
```
  libxml2Python = pkgs.buildEnv { # slightly hacky
    name = "libxml2+py-${self.libxml2.version}";
    paths = with libxml2; [ dev bin py ];
    inherit (libxml2) passthru;
    # the hook to find catalogs is hidden by buildEnv
    postBuild = ''
      mkdir "$out/nix-support"
      cp '${libxml2.dev}/nix-support/propagated-native-build-inputs' "$out/nix-support/"
    '';
  };
```
Honestly I'm a bit hesitant to add all that noise for what would result in a minor saving of disk space. (I just checked: The main library would cosume about 27MB, some tools built upon the lib in `bin` would consume 6MB and the python bindings are about 0.28MB) I got the feeling that at some point we will want to get rid of this "slightly hacky" solution. Personally at the moment I would rather keep this thing as simple as possible.
