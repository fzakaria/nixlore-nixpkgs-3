From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: 0.3.3 -> 0.4.3
Date: Sun, 25 Aug 2019 07:35:16 +0000
Message-ID: <67408.rc317385894@nixpkgs.nixlore.dev>
In-Reply-To: <67408.rc317373318@nixpkgs.nixlore.dev>
References: <67408@nixpkgs.nixlore.dev> <67408.rc317373318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67408#discussion_r317385894
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -1,21 +1,20 @@
> [...]
>  
> -  cargoSha256 = "153pxqj4jhlbacr7607q9yfw6h96ns5igbvssis8j3gn0xp6ssg6";
> -  cargoPatches = [ ./cargo-lock.patch ];
> +  cargoSha256 = "1hqlagwl94xcybfqq5h2mrz9296mjns2l598d6jclls7ac5wsdfc";
>  
>    nativeBuildInputs = [ pkgconfig makeWrapper ];
> -  buildInputs = [ cargo ] ++ stdenv.lib.optional stdenv.isDarwin Security;
> +  buildInputs = [ cargo zeromq ] ++ stdenv.lib.optional stdenv.isDarwin Security;

After taking a closer look, I'm pretty sure that you are right. Currently updating the PR accordingly :)
