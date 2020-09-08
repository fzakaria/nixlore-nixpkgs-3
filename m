From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: Get dotnet tool install working
Date: Tue, 08 Sep 2020 19:02:15 +0000
Message-ID: <66618.c689075250@nixpkgs.nixlore.dev>
In-Reply-To: <66618@nixpkgs.nixlore.dev>
References: <66618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66618#issuecomment-689075250
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the other two issues fixed, setting `DOTNET_ROOT` is the only one left.
For the dirty work, I have added this to my profile:
```
# set DOTNET_ROOT
if which dotnet > /dev/null; then
    export DOTNET_ROOT=$(dirname $(realpath $(which dotnet)))
fi
```

the environment variable can also be set with nix-shell or for packaging with `wrapProgram` eg
```
wrapProgram $out/bin/dotnetsay --set DOTNET_ROOT ${runtimePackage}
```

It is good enough now, so I am closing this.
