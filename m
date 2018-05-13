From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sun, 13 May 2018 15:36:05 +0000
Message-ID: <40391.rc187804936@nixpkgs.nixlore.dev>
In-Reply-To: <40391.rc187793513@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev> <40391.rc187793513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#discussion_r187804936
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smmap/default.nix b/pkgs/development/python-modules/smmap/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    description = "A pure python implementation of a sliding window memory map manager";
> +    homepage = https://github.com/gitpython-developers/smmap;
> +    maintainers = [ ];
> +    license = lib.licenses.bsd3;
> +  };
> +}
> +
> +# smmap2 = buildPythonPackage rec {

Ah thanks, forgot to remove that; I had initially thought about putting them both in one file, since they come from the same git repo and share the same meta info, but decided against it to keep the consistent directory name -> python import name. 

Removed.
