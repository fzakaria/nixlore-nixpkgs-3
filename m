From: "themoritz" <themoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.kafka-python: init at 1.3.5
Date: Tue, 12 Dec 2017 07:32:04 +0000
Message-ID: <32570.rc156287799@nixpkgs.nixlore.dev>
In-Reply-To: <32570.rc156160945@nixpkgs.nixlore.dev>
References: <32570@nixpkgs.nixlore.dev> <32570.rc156160945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32570#discussion_r156287799
X-GitHub-Login: themoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kafka-python/default.nix b/pkgs/development/python-modules/kafka-python/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "kafka-python";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "19m9fdckxqngrgh0www7g8rgi7z0kq13wkhcqy1r8aa4sxad0f5j";
> +  };
> +
> +  buildInputs = [ tox ];

If tests run successfully without any `checkInputs`, is there a need to add them?
