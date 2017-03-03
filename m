From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring St in /etc/nixos/configuration.nix
Date: Fri, 03 Mar 2017 17:50:43 +0000
Message-ID: <23200.c284022653@nixpkgs.nixlore.dev>
In-Reply-To: <23200@nixpkgs.nixlore.dev>
References: <23200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23200#issuecomment-284022653
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    (pkgs.lib.overrideDerivation pkgs.st (attrs: {
      configFile = builtins.readFile ./st-config.h;
    }))
```

should be 
```
    (pkgs.st.overrideAttrs (attrs: {
      configFile = builtins.readFile ./st-config.h;
    }))
```

afaik.
