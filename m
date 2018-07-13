From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 17:02:35 +0000
Message-ID: <43470.c404893357@nixpkgs.nixlore.dev>
In-Reply-To: <43470@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#issuecomment-404893357
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it could use some examples. The docs are a little (accidentally) misleading in some places.

Here's basically how to install the lazy pack with FPS enabled and a theme, assuming your reference to the unstable `nixpkgs` tree is called `unstable`:

```nix
      (unstable.dwarf-fortress-packages.dwarf-fortress-full.override {
        theme = "cla";
        enableFPS = true;
      })
```
