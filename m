From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.coordinates: init at 0.4.0
Date: Thu, 09 Jan 2020 00:54:53 +0000
Message-ID: <77335.rc364516021@nixpkgs.nixlore.dev>
In-Reply-To: <77335.patch.71fa74ed98d1@nixpkgs.nixlore.dev>
References: <77335@nixpkgs.nixlore.dev> <77335.patch.71fa74ed98d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77335#discussion_r364516021
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coordinates/default.nix b/pkgs/development/python-modules/coordinates/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1zha594rshjg3qjq9mrai2hfldya282ihasp2i3km7b2j4gjdw2b";
> +  };
> +
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    pytest tests/

should be (not ideal admittedly)

checkPhase = ''
  runHook preCheck
  pytest tests/
  runHook postCheck
'';
