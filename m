From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nats: update versions, rename gnatsd, add libnats
Date: Tue, 29 Oct 2019 04:14:03 +0000
Message-ID: <72206.rc339887779@nixpkgs.nixlore.dev>
In-Reply-To: <72206.patch.a464a3ed8c47@nixpkgs.nixlore.dev>
References: <72206@nixpkgs.nixlore.dev> <72206.patch.a464a3ed8c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72206#discussion_r339887779
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnats-c/default.nix b/pkgs/development/libraries/libnats-c/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname   = "libnats";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner  = "nats-io";
> +    repo   = "nats.c";
> +    rev    = "refs/tags/v${version}";

How does this work? `fetchFromGitHub` will use fetchzip if you didn't use `fetchSubmodules`, so this would make it fetch `"https://github.com/nats-io/nats.c/archive/refs/tags/v${version}.tar.gz"` not `https://github.com/nats-io/nats.c/archive/v2.1.0.tar.gz`.
