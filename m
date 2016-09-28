From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 28 Sep 2016 06:44:43 +0000
Message-ID: <19023.rc80851631@nixpkgs.nixlore.dev>
In-Reply-To: <19023.r1875043@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev> <19023.r1875043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r80851631
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -29468,4 +29468,97 @@ in modules // {
> [...]
> +
> +    propagatedBuildInputs = with self; [
> +      gevent greenlet netaddr python-etcd datrie ijson
> +      msgpack pyparsing urllib3 posix-spawn prometheus_client
> +    ];
> +
> +    patchPhase = ''
> +      makeWrapper "${self.python}/bin/python" "$out/bin/felix-python" \

so you want a Python interpreter that can find that package? For that, we have `python.buildEnv`/`python.withPackages`. Where do you use this `felix-python`?
