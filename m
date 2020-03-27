From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 27 Mar 2020 09:28:02 +0000
Message-ID: <82939.rc399134348@nixpkgs.nixlore.dev>
In-Reply-To: <82939.patch.4179075b4d6c@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.patch.4179075b4d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399134348
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bcunit/default.nix b/pkgs/tools/misc/bcunit/default.nix
> @@ -1,22 +1,22 @@
> [...]
> -    sha256 = "063yl7kxkix76r49qrj0h1qpz2p538d1yw8aih0x4i47g35k00y7";
> +  pname = "bcunit";
> +  # Latest release 3.0.2 is missing some functions needed by bctoolbox. See:
> +  # https://gitlab.linphone.org/BC/public/bcunit/issues/1
> +  version = "unstable-2019-11-19";
> +
> +  buildInputs = [ cmake ];
> +  src = fetchurl {

use fetchFromGitLab
