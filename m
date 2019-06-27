From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Thu, 27 Jun 2019 21:14:12 +0000
Message-ID: <63863.rc298372858@nixpkgs.nixlore.dev>
In-Reply-To: <63863.patch.8dd6394cdc88@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.patch.8dd6394cdc88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298372858
X-GitHub-Login: kalbasit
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

the only good thing this custom build is getting you is the ldflags. Please add the ldflags manually and remove both of your custom phases.

Example:

https://github.com/NixOS/nixpkgs/blob/576ffb1f32267a022efc0976c4b95b85b4b5d16d/pkgs/development/tools/conftest/default.nix#L14-L17
