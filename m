From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.paho-mqtt: 1.1 -> 1.4.0
Date: Wed, 17 Oct 2018 19:38:10 +0000
Message-ID: <48473.rc226067886@nixpkgs.nixlore.dev>
In-Reply-To: <48473.rc225788900@nixpkgs.nixlore.dev>
References: <48473@nixpkgs.nixlore.dev> <48473.rc225788900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48473#discussion_r226067886
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paho-mqtt/default.nix b/pkgs/development/python-modules/paho-mqtt/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "eclipse";
> +    repo = "paho.mqtt.python";
> +    rev = "v${version}";
> +    sha256 = "1xg9ppz2lqacd9prsrx93q2wfkjjyla03xlfw74aj1alz9ki5hrs";
> +  };
> +
> +  buildInputs = [ pylama ];

pylama is a linter - right, we don't necessarily need to lint the codebase, although I'd still suggest to keep running the unit tests ;-)
