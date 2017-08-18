From: "binaryphile" <binaryphile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Datadog: package update + module refactoring
Date: Fri, 18 Aug 2017 13:24:37 +0000
Message-ID: <26350.rc133957509@nixpkgs.nixlore.dev>
In-Reply-To: <26350.patch.fabc6d1ef97b@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev> <26350.patch.fabc6d1ef97b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350#discussion_r133957509
X-GitHub-Login: binaryphile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/default.nix b/pkgs/tools/networking/dd-agent/default.nix
> @@ -26,61 +33,158 @@ let
> [...]
> +    pythonPackages.python-etcd
> +    pythonPackages.pyyaml
> +    pythonPackages.requests
> +    pythonPackages.simplejson
> +    pythonPackages.supervisor
> +    pythonPackages.tornado_3_2_2
> +    pythonPackages.uptime
> +  ] ++ extraBuildInputs;

Since this PR seems to be the direction dd-agent is going for updates, I wanted to let you know that I discovered a problem with the existing package which could be fixed here.

dd-agent has proxy functionality which is currently not working because it relies on pycurl, which is not in the package dependencies.  I've patched it for my install, but official support by adding the pycurl dependency here would fix a bug in the current package.
