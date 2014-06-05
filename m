From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: myEnvFun for IPython with Nix on openSuse host
Date: Thu, 05 Jun 2014 08:02:56 +0000
Message-ID: <2818.c45191511@nixpkgs.nixlore.dev>
In-Reply-To: <2818@nixpkgs.nixlore.dev>
References: <2818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2818#issuecomment-45191511
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aherrmann The fix must go in gdk-pixbuf/setup-hook.sh , it must not only check whether it's $IN_NIX_SHELL, but also whether $out is empty. A quick fix would be faking the env var out=/tmp/sometempdir
