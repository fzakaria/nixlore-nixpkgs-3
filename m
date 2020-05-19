From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.tsun doesn't start up
Date: Tue, 19 May 2020 05:10:18 +0000
Message-ID: <88046.c630583777@nixpkgs.nixlore.dev>
In-Reply-To: <88046@nixpkgs.nixlore.dev>
References: <88046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88046#issuecomment-630583777
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it is a bit confusing, but seems you need nodejs as well, this works for me:
```
nix-shell -p nodejs nodePackages.typescript nodePackages.tsun --run tsun
```

It seems without nodejs it won't setup the `NODE_PATH` which is used for the modules to be found.
