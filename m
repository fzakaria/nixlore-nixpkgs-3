From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearchPlugins: fix plugins, add s3-repository and gcs-repository plugin
Date: Tue, 07 May 2019 11:28:26 +0000
Message-ID: <61045.rc281582392@nixpkgs.nixlore.dev>
In-Reply-To: <61045.rc281535726@nixpkgs.nixlore.dev>
References: <61045@nixpkgs.nixlore.dev> <61045.rc281535726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61045#discussion_r281582392
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
> @@ -1,12 +1,17 @@
> [...]
>    esPlugin = a@{
>      pluginName,
>      installPhase ? ''
>        mkdir -p $out/config
>        mkdir -p $out/plugins
> -      ES_HOME=$out ${elasticsearch-oss}/bin/elasticsearch-plugin install --batch -v file://$src
> +      ln -s ${elasticsearch}/lib $out/lib
> +      ES_HOME=$out ${elasticsearch}/bin/elasticsearch-plugin install --batch -v file://$src

Ahh nvm i forgot to commit changed `all-packages.nix`
