From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumWrapper fails to build
Date: Fri, 29 Aug 2014 11:18:04 +0000
Message-ID: <3839.c53863876@nixpkgs.nixlore.dev>
In-Reply-To: <3839@nixpkgs.nixlore.dev>
References: <3839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3839#issuecomment-53863876
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was puzzled by this because I can reproduce the problem on the master of nixpkgs, with no modifications by me, but I think I figured it out. Hydra is building chromiumWrapper in it's regular state, without plugins. The Pepper Flash plugin is what is causing the offending source file to be compiled. Relevant snippet from my /etc/nixos/configuration.nix :

```
    chromium = {
      enablePepperFlash = true;
      jre = true;
    };
```

allowUnfree = true; might be needed too.

I'd really appreciate it if someone else could verify, just as a sanity test :)
