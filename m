From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Wed, 28 Feb 2018 07:12:52 +0000
Message-ID: <36108.rc171158389@nixpkgs.nixlore.dev>
In-Reply-To: <36108.patch.91456c67059e@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev> <36108.patch.91456c67059e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#discussion_r171158389
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sseclient/default.nix b/pkgs/development/python-modules/sseclient/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1n9f3rqrkzig27v0iki2flf56z4g4pwych40j1d82pf3p0bsyq0p";
> +  };
> +
> +  propagatedBuildInputs = [ requests six ];
> +
> +  # it doesn't find any tests to run and then errors out
> +  doCheck = false;

We should probably fetch from GitHub in that case. I've opened an upstream PR: https://github.com/btubbs/sseclient/pull/12
