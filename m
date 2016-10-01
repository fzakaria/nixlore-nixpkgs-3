From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: build embedded, uwsgi: enable php plugin
Date: Sat, 01 Oct 2016 18:58:38 +0000
Message-ID: <19139.rc81456264@nixpkgs.nixlore.dev>
In-Reply-To: <19139.patch.0c4628dc30c8@nixpkgs.nixlore.dev>
References: <19139@nixpkgs.nixlore.dev> <19139.patch.0c4628dc30c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19139#discussion_r81456264
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
> @@ -74,7 +79,7 @@ stdenv.mkDerivation rec {
>    buildPhase = ''
>      mkdir -p $pluginDir
>      python3 uwsgiconfig.py --build nixos
> -    ${lib.concatMapStringsSep ";" (x: "${x.interpreter or "python3"} uwsgiconfig.py --plugin ${x.path} nixos ${x.name}") needed}
> +    ${lib.concatMapStringsSep ";" (x: "${x.preBuild or ""} ${x.interpreter or "python3"} uwsgiconfig.py --plugin ${x.path} nixos ${x.name}") needed}

Add a semicolon after `preBuild` here so that we wouldn't need to add it in every `preBuild` by hand. You can fallback to `true` so that if `preBuild` is not set it evaluates to `true;`.
