From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Sat, 24 Aug 2019 03:17:24 +0000
Message-ID: <65625.c524513212@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-524513212
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm starting to figure this out. I added the path to that overlay to my configuration.nix, in the option nixpkgs.overlays, but when it builds it gives me this error: 

```
ERROR: No matching distribution found for jsonschema~=2.6 (from aws-sam-translator==1.11.0)
builder for '/nix/store/6kavds28mhh453923xy3097j511q6lyi-python3.7-aws-sam-translator-1.11.0.drv' failed with exit code 1
cannot build derivation '/nix/store/h6j2j1saxrz7pwk649x1wj66321jh0nm-python3.7-cfn-lint-0.19.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fr8lyy4rdczrzlsvwhfxszql9gnchlc0-python3.7-moto-1.3.10.drv': 1 dependencies couldn't be built
```
