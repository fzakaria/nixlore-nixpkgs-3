From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: init at 1.2.1
Date: Wed, 18 Oct 2017 16:51:10 +0000
Message-ID: <30528.rc145475444@nixpkgs.nixlore.dev>
In-Reply-To: <30528.rc145462098@nixpkgs.nixlore.dev>
References: <30528@nixpkgs.nixlore.dev> <30528.rc145462098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30528#discussion_r145475444
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -0,0 +1,271 @@
> [...]
> +    };
> +
> +    users = mkIf (cfg.user == "gitea") {
> +      extraUsers.gitea = {
> +        description = "Gitea Service";
> +        home = cfg.stateDir;
> +        createHome = true;
> +        shell = pkgs.bash;

good catch, copied the old module. This is gone and it still works.
