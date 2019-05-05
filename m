From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix home-assistant fitbit support
Date: Sun, 05 May 2019 11:58:45 +0000
Message-ID: <60953.rc281018136@nixpkgs.nixlore.dev>
In-Reply-To: <60953.rc281007460@nixpkgs.nixlore.dev>
References: <60953@nixpkgs.nixlore.dev> <60953.rc281007460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60953#discussion_r281018136
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fitbit/default.nix b/pkgs/development/python-modules/fitbit/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [ dateutil requests_oauthlib ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "9a88a790659c318762d1a30ad3d831393044f3040ca5d24959ca14eb3c1e256a";
> +  };
> +
> +  # Tests require "Sphinx<1.4,>=1.2".

Done. Some more changes were required to make tests actually work (turns out the source package in PyPi is missing the unit tests modules...).
