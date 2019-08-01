From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Thu, 01 Aug 2019 02:43:53 +0000
Message-ID: <65480.rc309504369@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc308494484@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc308494484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r309504369
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev    = "v${version}";
> +    sha256 = "0ijwpwlwwbfh9fdfbwz6dgi6hpmaav2jm56mzxm6as50iwnb59fx";
> +  };
> +
> +  buildInputs = [ qtbase cpp-utilities qtutilities webviewProvider jsProvider ] 
> +    ++ lib.optional enableKioPlugin kio
> +    ++ lib.optional enablePlasmoid extra-cmake-modules
> +    ++ lib.optional enablePlasmoid plasma-framework

`optionals` takes a list and returns a list, whilel `optional` takes a single value and returns a list. If you still have issues please paste the troublesome line.
