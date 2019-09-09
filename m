From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 12:47:56 +0000
Message-ID: <68327.rc322222731@nixpkgs.nixlore.dev>
In-Reply-To: <68327.rc322073377@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.rc322073377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322222731
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,273 @@
> [...]
> +      instance = {
> +        type = "emperor";
> +        vassals.moin = {
> +          type = "normal";
> +          pythonPackages = self: [ pkg ];
> +          pythonpath = "${dataDir}/config";
> +          chdir = dataDir;
> +          wsgi-file = pkgs.writeScript "moin.wsgi" moinWSGI;

Right, this is mostly leftover from me trying to figure out how to pass configuration directory to the wiki engine.

However the way it's implemented has the benefit that uwsgi is restarted whenever wiki configuration is changed. Is there a way to do this with uwsgi directly so there would be no reason to generate the file?
