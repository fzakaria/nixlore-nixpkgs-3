From: "plchldr" <plchldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Oracle JDK 8 gets upgraded to Oracle JDK 9 on `nix-env -u`
Date: Sat, 20 Jan 2018 11:57:45 +0000
Message-ID: <34005.c359166274@nixpkgs.nixlore.dev>
In-Reply-To: <34005@nixpkgs.nixlore.dev>
References: <34005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34005#issuecomment-359166274
X-GitHub-Login: plchldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -i [name]` apparently searches in all package names for `name` and in case of multiple results choses one for you. If you want a bit more control in this case, you can use `nox`:
```
>nox oraclejdk-8u151                                                                                                                                                 
Refreshing cache
1 oraclejdk-8u151 (nixos.oraclejdk)
2 oraclejdk-8u151 (nixos.oraclejdk8)
Packages to install:
```
So I'm assuming that you actually installed the first attribute, but that shouldn't have changed recently .. did you perhaps override it somehow?
