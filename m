From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Fri, 03 Jul 2020 23:52:09 +0000
Message-ID: <84150.rc449720874@nixpkgs.nixlore.dev>
In-Reply-To: <84150.patch.fa027d9287b2@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev> <84150.patch.fa027d9287b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#discussion_r449720874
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

this also causes the python interpreter to be exported, and it's not really needed since you're wrapping the executable anyway.
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-84150-1]$ nix-shell --pure -p "with import ./nixpkgs {}; mirage-im"

[nix-shell:/home/jon/.cache/nixpkgs-review/pr-84150-1]$ python --version
Python 3.8.3
```
