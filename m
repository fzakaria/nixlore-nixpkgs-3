From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch6: refactor plugins
Date: Fri, 03 Aug 2018 00:46:15 +0000
Message-ID: <44339.rc207415052@nixpkgs.nixlore.dev>
In-Reply-To: <44339.patch.80b11aec4d1c@nixpkgs.nixlore.dev>
References: <44339@nixpkgs.nixlore.dev> <44339.patch.80b11aec4d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44339#discussion_r207415052
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/plugins-6.x.nix b/pkgs/servers/search/elasticsearch/plugins-6.x.nix
> @@ -0,0 +1,41 @@
> [...]
> +      };
> +    });
> +in {
> +
> +  discovery-ec2 = esPlugin {
> +    name = "elasticsearch-discovery-ec2-${version}";
> +    pluginName = "discovery-ec2";
> +    version = "${elk6Version}";

This can be simplified to `version = elk6Version;`.
