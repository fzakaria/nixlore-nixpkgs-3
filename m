From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsharp: init at 4.1.7
Date: Mon, 17 Apr 2017 02:13:17 +0000
Message-ID: <24385.c294390742@nixpkgs.nixlore.dev>
In-Reply-To: <24385@nixpkgs.nixlore.dev>
References: <24385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24385#issuecomment-294390742
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kuznero I don't know much about .NET or F#, but just for your future reference,

```
cd nixpkgs
export NIXPKGS=$(pwd)
nix-build -A fsharp41 $NIXPKGS
```

you don't need the `$NIXPKGS` variable. `nix-build` defaults to pointing at the current directory if not passed any arguments, so `nix-build -A fsharp41` should do the exact same thing for you.
