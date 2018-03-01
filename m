From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA glm failing to compile on unstable
Date: Thu, 01 Mar 2018 14:40:11 +0000
Message-ID: <36165.c369612241@nixpkgs.nixlore.dev>
In-Reply-To: <36165@nixpkgs.nixlore.dev>
References: <36165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36165#issuecomment-369612241
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed. Adding the following override fixed it for me:
```
  nixpkgs.config = {
    allowUnfree = true;

    # Create an alias for the unstable channel
    packageOverrides = pkgs: {
      unstable = import <nixpkgs-unstable> {
        # pass the nixpkgs config to the unstable alias
        # to ensure `allowUnfree = true;` is propagated:
        config = config.nixpkgs.config;
      };

      # 
      glm = (import <nixpkgs-unstable> {}).glm;
    };
  };

```
