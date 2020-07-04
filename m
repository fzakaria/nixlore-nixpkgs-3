From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Sat, 04 Jul 2020 02:54:39 +0000
Message-ID: <84150.rc449732241@nixpkgs.nixlore.dev>
In-Reply-To: <84150.rc449720874@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev> <84150.rc449720874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#discussion_r449732241
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mirage/default.nix b/pkgs/applications/networking/instant-messengers/mirage/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  buildInputs = [
> +    qtbase qtmultimedia
> +    qtquickcontrols2
> +    qtkeychain qtgraphicaleffects
> +    olm pyotherside
> +  ];
> +
> +  propagatedBuildInputs = pypkgs;

Yea, I was looking into a way around this, the `buildPythonPath` searches what being propagated to collect the entire python dependency tree. However, this also exports the python interpreter to the user's environment :(
