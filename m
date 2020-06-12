From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geonkick: init at 2.3.3
Date: Fri, 12 Jun 2020 12:45:45 +0000
Message-ID: <82442.rc439396462@nixpkgs.nixlore.dev>
In-Reply-To: <82442.patch.6239e44edf83@nixpkgs.nixlore.dev>
References: <82442@nixpkgs.nixlore.dev> <82442.patch.6239e44edf83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82442#discussion_r439396462
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/redkite/default.nix b/pkgs/development/libraries/redkite/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ cairo ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    homepage = "https://gitlab.com/iurie-sw/redkite";
> +    description = "A small GUI toolkit";
> +    license = stdenv.lib.licenses.gpl3;

Readme says GPL 3 but [source code](https://gitlab.com/iurie-sw/redkite/-/blob/7e15627dfd54c748129fe1cff9a4f83f034b1d9a/src/RkContainer.cpp#L9-11) says +. Needs clarification from upstream.
