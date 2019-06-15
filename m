From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zabbix: adding zabbix proxy support
Date: Sat, 15 Jun 2019 01:01:28 +0000
Message-ID: <63130.rc294028856@nixpkgs.nixlore.dev>
In-Reply-To: <63130.patch.155c11eb1cc2@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev> <63130.patch.155c11eb1cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130#discussion_r294028856
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
> @@ -0,0 +1,133 @@
> [...]
> +    services.zabbixProxy.server = mkOption {
> +       default = "127.0.0.1";
> +       description = ''
> +         The IP address or hostname of the Zabbix server to connect to.
> +       '';
> +    };
> +
> +    services.zabbixProxy.dbServer = mkOption {

My own opinion here... feel free to take it or leave it.

In https://github.com/NixOS/nixpkgs/issues/62073 I'm trying to standardize database naming conventions and options available. It would be awesome if in this PR you added a few more options like `type`, `port`, `user`, `socket`, and `createLocally`. You could take a look at https://github.com/NixOS/nixpkgs/commit/615f8b8982b26bbb1a3e202be020d27a9f205c62 to see a decent example of what I'm thinking of.

Again... my opinion, take it or leave it. :smile:
