From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.stestr: init at 2.6.0
Date: Sun, 23 Feb 2020 18:20:06 +0000
Message-ID: <78879.rc383026728@nixpkgs.nixlore.dev>
In-Reply-To: <78879.patch.d298702cae5e@nixpkgs.nixlore.dev>
References: <78879@nixpkgs.nixlore.dev> <78879.patch.d298702cae5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78879#discussion_r383026728
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5929,6 +5929,10 @@ in {
>  
>    python_statsd = callPackage ../development/python-modules/python_statsd { };
>  
> +  stestr = callPackage ../development/python-modules/stestr {
> +    pythonSubunit = self.subunit;

What happens if you just import at the derivation's header `subunit`?
