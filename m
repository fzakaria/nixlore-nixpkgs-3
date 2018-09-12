From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.Nikola: 7.8.15 -> 8.0.1
Date: Wed, 12 Sep 2018 18:23:53 +0000
Message-ID: <46564.rc217139885@nixpkgs.nixlore.dev>
In-Reply-To: <46564.patch.b25bb5c963be@nixpkgs.nixlore.dev>
References: <46564@nixpkgs.nixlore.dev> <46564.patch.b25bb5c963be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46564#discussion_r217139885
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Logbook/default.nix b/pkgs/development/python-modules/Logbook/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "1.4.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1n8wzm2nc99gbvb44y2fbb59sy3c4awkwfgy4pbwv7z892ykw2iw";
> +  };
> +
> +  buildInputs = [ pytest ] ++ lib.optionals (!isPy3k) [ mock ];

checkInputs
