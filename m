From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 14:10:33 +0000
Message-ID: <69175.rc326903192@nixpkgs.nixlore.dev>
In-Reply-To: <69175.rc326878378@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.rc326878378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326903192
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,219 @@
> [...]
> +      [example-snapp]
> +      keyfile=${cfg.dataDir}/.lokinet/example-snap-keyfile.private
> +      ifaddr=${cfg.snapp.ifAddr}
> +      ifname=${cfg.snapp.ifName}
> +    '' + cfg.snapp.extraConfig;
> +  };
> +
> +  configFile = pkgs.writeTextFile {

Great. You can see it mostly implemented [here](https://github.com/Chiiruno/nixpkgs/commit/d6dfb0212335d909d7187be044ce03e54d521aa9).
