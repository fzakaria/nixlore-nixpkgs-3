From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.paho-mqtt: 1.1 -> 1.4.0
Date: Wed, 17 Oct 2018 06:01:47 +0000
Message-ID: <48473.rc225788900@nixpkgs.nixlore.dev>
In-Reply-To: <48473.patch.f0e084938727@nixpkgs.nixlore.dev>
References: <48473@nixpkgs.nixlore.dev> <48473.patch.f0e084938727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48473#discussion_r225788900
X-GitHub-Login: FRidh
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

I suppose this is used for tests, or not? If so, it should be in checkInputs. Also, I think we can avoid including it altogether as it doesn't really make much sense having it running in our build.
