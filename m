From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 08:19:45 +0000
Message-ID: <48450.rc225074917@nixpkgs.nixlore.dev>
In-Reply-To: <48450.patch.1f9188b708da@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev> <48450.patch.1f9188b708da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#discussion_r225074917
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/3.1.nix b/pkgs/development/libraries/protobuf/3.1.nix
> @@ -1,6 +1,8 @@
> -{ callPackage, ... }:
> +{ callPackage, externalProtoc, buildProtobuf, ... }:
>  
>  callPackage ./generic-v3.nix {
>    version = "3.1.0";
>    sha256 = "0qlvpsmqgh9nw0k4zrxlxf75pafi3p0ahz99v6761b903y8qyv4i";
> +  externalProtoc = externalProtoc;
> +  buildProtobuf = buildProtobuf;

You could use `inherit externalProtoc buildProtobuf;` instead here.
