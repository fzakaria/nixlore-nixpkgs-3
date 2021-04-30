From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add bisq
Date: Fri, 30 Apr 2021 08:16:02 +0000
Message-ID: <69807.c829926699@nixpkgs.nixlore.dev>
In-Reply-To: <69807@nixpkgs.nixlore.dev>
References: <69807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69807#issuecomment-829926699
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is missing in your NUR definition. You first need to import the NUR so that you get a function. Then, apply the function. Like this:

```
nixpkgs.config = {
    packageOverrides = pkgs: {
      nur = import (builtins.fetchTarball {
          url = "https://github.com/nix-community/NUR/archive/a7542645ecbbdec548e22c16753ce51377ed5f64.tar.gz";
          sha256 = "0gvfpjbjid812gj9dkgb1i9p09idh3v0z2xam8i3qv6k1yhhwa41";
      }) { pkgs = unstable; };
    };
  };
```
