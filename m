From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zmap: init at 2.1.1
Date: Thu, 09 May 2019 15:10:27 +0000
Message-ID: <61048.rc282531375@nixpkgs.nixlore.dev>
In-Reply-To: <61048.rc281846088@nixpkgs.nixlore.dev>
References: <61048@nixpkgs.nixlore.dev> <61048.rc281846088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61048#discussion_r282531375
X-GitHub-Login: Ma27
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

Unfortunately I don't have the resources and experience to fix broken darwin builds. I actually hoped that darwin would've worked out of the box and wanted to wait for ofborg's results.

My suggestion is that we restrict the build to linux platforms for now and let the issue fix someone with more experience here, if the demanded :)
