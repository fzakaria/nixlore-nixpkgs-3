From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-docx: init at 0.8.6
Date: Fri, 13 Apr 2018 08:42:46 +0000
Message-ID: <38722.rc181321782@nixpkgs.nixlore.dev>
In-Reply-To: <38722.patch.cf8046e188ec@nixpkgs.nixlore.dev>
References: <38722@nixpkgs.nixlore.dev> <38722.patch.cf8046e188ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38722#discussion_r181321782
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-docx/default.nix b/pkgs/development/python-modules/python-docx/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.8.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "117i84s6fcdsrfckbvznnqgqwhnf1x0523ps16cki8sg9byydv2m";
> +  };
> +
> +  buildInputs = [ behave lxml pytest pyparsing mock ];

lxml belongs into `propagatedBuildInputs`, the rest into `checkInputs`
