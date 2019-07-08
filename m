From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Mon, 08 Jul 2019 12:02:24 +0000
Message-ID: <51161.c509197177@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#issuecomment-509197177
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What else is required?

Not required, but the link in `homepage` should be quoted now. The deprecation of the unquoted style is being discussed in an RFC.
```Nix
    homepage = "https://www.palemoon.org/";
```

Besides that, does this build on NixOS? I tried a very similar expression, changing:
· name -> pname,
· quoted homepage,
· $n.png -> default$n.png (maybe doesn't apply for 28.2.1 but was needed for the latest release)
Attempted to `nix-build` 28.2.1 and well as several newer releases in a VM but got the error from my earlier comment. :confused: 

Deleting those files from the manifest lets the packaging finish, but that is most definitely not gonna be desired by upstream if we include the official branding.
