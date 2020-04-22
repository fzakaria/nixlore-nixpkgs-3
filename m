From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: unstable-2020-01-05 -> 1.6.0-rc
Date: Wed, 22 Apr 2020 02:41:02 +0000
Message-ID: <85679.rc412626733@nixpkgs.nixlore.dev>
In-Reply-To: <85679.patch.56ab879c3ff9@nixpkgs.nixlore.dev>
References: <85679@nixpkgs.nixlore.dev> <85679.patch.56ab879c3ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85679#discussion_r412626733
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/pcsx2/default.nix b/pkgs/misc/emulators/pcsx2/default.nix
> @@ -5,15 +5,22 @@
> [...]
> +    sha256 = "0s7mxq2cgzwjfsq0vhpz6ljk7wr725nxg48128iyirf85585l691";
>    };
>  
> +  patches = [
> +    # cherrypicked from
> +    # https://github.com/PCSX2/pcsx2/issues/2669
> +    # https://github.com/PCSX2/pcsx2/commit/e8ed18febaa046a3383a4b960517372a5bc554d1
> +    ./gcc8.patch

Does `fetchpatch` not work?
