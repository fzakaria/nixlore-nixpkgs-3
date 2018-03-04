From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Sun, 04 Mar 2018 22:47:38 +0000
Message-ID: <36108.rc172068217@nixpkgs.nixlore.dev>
In-Reply-To: <36108.rc171158389@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev> <36108.rc171158389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#discussion_r172068217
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

I have updated it to 0.0.19 and enabled the tests.
