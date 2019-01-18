From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: findutils locate is installed by default
Date: Fri, 18 Jan 2019 17:10:26 +0000
Message-ID: <53925.c455619311@nixpkgs.nixlore.dev>
In-Reply-To: <53925@nixpkgs.nixlore.dev>
References: <53925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53925#issuecomment-455619311
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does mlocate require setuid? That may be the reason why mlocate is not preferred here.

You can make NixOS use mlocate with:

```
services.locate.locate = pkgs.mlocate;
```
