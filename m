From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CodiMD does not provide options for storing db password outside the Nix store
Date: Sun, 17 Nov 2019 04:20:50 +0000
Message-ID: <73502.c554702919@nixpkgs.nixlore.dev>
In-Reply-To: <73502@nixpkgs.nixlore.dev>
References: <73502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73502#issuecomment-554702919
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems doable. Could create a set of `database` options, [much](https://nixos.org/nixos/options.html#services.moodle.database.) [like](https://nixos.org/nixos/options.html#services.zabbixserver.database.) [some](https://nixos.org/nixos/options.html#services.gitea.database.) [other](https://nixos.org/nixos/options.html#services.redmine.database.) [services](https://nixos.org/nixos/options.html#services.grafana.database.) [have](https://nixos.org/nixos/options.html#services.wordpress.%3Cname%3E.database.) and then use `jq` to patch in the `database.passwordFile` in the `systemd` `preStart` script.
