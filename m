From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zmap: init at 2.1.1
Date: Thu, 09 May 2019 16:20:01 +0000
Message-ID: <61048.rc282561240@nixpkgs.nixlore.dev>
In-Reply-To: <61048.rc281846088@nixpkgs.nixlore.dev>
References: <61048@nixpkgs.nixlore.dev> <61048.rc281846088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61048#discussion_r282561240
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/zmap/default.nix b/pkgs/tools/security/zmap/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  dontUseCmakeBuildDir = true;
> +
> +  nativeBuildInputs = [ cmake pkgconfig gengetopt flex byacc ];
> +  buildInputs = [ libjson json_c gmp libpcap ];
> +
> +  outputs = [ "out" "man" ];
> +
> +  meta = with stdenv.lib; {

Oh no, I don't expect you to do anything outside your means.

I think you can still set platforms but mark it as broken for darwin.
