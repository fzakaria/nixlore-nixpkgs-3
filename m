From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: init at 0.5.0
Date: Tue, 12 Nov 2019 13:26:31 +0000
Message-ID: <73121.c552892238@nixpkgs.nixlore.dev>
In-Reply-To: <73121@nixpkgs.nixlore.dev>
References: <73121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73121#issuecomment-552892238
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanjs sorry for the delay, I've applied your patch adding you as co-author :)
>Can't figure out where it comes from (at least with just (rip)grep 

`cargoDeps` is [accesible outside of the derivation](https://github.com/marsam/nixpkgs/blob/a8942c6cbd737c4ce989caab5a5ae2a05b9a5d43/pkgs/build-support/rust/default.nix#L180), so you could do something like:
```shell
$ rg python3 $(nix-build -A nushell.cargoDeps)
````
![image](https://user-images.githubusercontent.com/65531/68675194-64207900-0525-11ea-8236-2e40dde0b5c4.png)
in this case,  the python3 requirement comes from xcb as build dependency
