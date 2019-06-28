From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Fri, 28 Jun 2019 05:21:59 +0000
Message-ID: <63863.rc298456287@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc298372858@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc298372858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298456287
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/yggdrasil/default.nix b/pkgs/tools/networking/yggdrasil/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  modSha256 = "1r942mqlq9lqxizxi33768jp4j706mwa2fliz0qbkh98r4ri2292";
> +
> +  subPackages = [ "." ];
> +
> +  buildPhase = ''
> +    export PKGNAME="${pname}"
> +    export PKGVER="${version}"
> +    ./build

Ok, I tried it without the custom phases and with this:
```

 buildFlagsArray = ''
     -ldflags=
         -X github.com/yggdrasil-network/yggdrasil-go/src/yggdrasil.buildVersion=${version}
         -X github.com/yggdrasil-network/yggdrasil-go/src/yggdrasil.buildName=${pname}
  '';
```
which is what it looks to me like yggdrasil's build script is setting the ldflags to, see [here](https://github.com/yggdrasil-network/yggdrasil-go/blob/master/build).

Result:
```
can't load package: package github.com/yggdrasil-network/yggdrasil-go: unknown import path "github.com/yggdrasil-network/yggdrasil-go": cannot find module providing package github.com/yggdrasil-network/yggdrasil-go
builder for '/nix/store/4d1c005ypmly2vx45apn733jcs7f820s-yggdrasil-0.3.5.drv' failed with exit code 1
error: build of '/nix/store/4d1c005ypmly2vx45apn733jcs7f820s-yggdrasil-0.3.5.drv' failed
```
