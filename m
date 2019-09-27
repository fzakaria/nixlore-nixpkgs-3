From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add verifyCargoDeps option
Date: Fri, 27 Sep 2019 10:10:02 +0000
Message-ID: <67387.rc329004189@nixpkgs.nixlore.dev>
In-Reply-To: <67387.rc328840314@nixpkgs.nixlore.dev>
References: <67387@nixpkgs.nixlore.dev> <67387.rc328840314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67387#discussion_r329004189
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -11,6 +11,7 @@
>  , buildInputs ? []
>  , nativeBuildInputs ? []
>  , cargoUpdateHook ? ""
> +, cargoCopyLockfile ? false

Ok I renamed it to `verifyCargoDeps`. The Cargo.lock is just an implementation detail to verify that the cargoDeps is not out of date.
