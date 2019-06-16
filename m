From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: Optimal NixOS integration
Date: Sun, 16 Jun 2019 13:15:46 +0000
Message-ID: <57602.c502451365@nixpkgs.nixlore.dev>
In-Reply-To: <57602@nixpkgs.nixlore.dev>
References: <57602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-502451365
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NilsIrl
> 
> How to make it work under sway? This doesn't show anything for me
> 
> ```
> nix-build -A bemenu
> ./result/bin/bemenu
> ```

I had the same problem. Bemenu is only in the master branch.
```bash
git clone git@github.com:NixOS/nixpkgs.git
nix-build -A bemenu -I nixpkgs=nixpkgs/
# OR
nix-build -A bemenu -I nixpkgs/
```

The part after the `=` is the path to your local copy of the nixpkgs repository
I am not sure if you need `nixpkgs=`
