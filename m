From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: init at 1.2.1
Date: Wed, 18 Oct 2017 16:01:39 +0000
Message-ID: <30528.rc145462098@nixpkgs.nixlore.dev>
In-Reply-To: <30528.patch.66201d49bb3f@nixpkgs.nixlore.dev>
References: <30528@nixpkgs.nixlore.dev> <30528.patch.66201d49bb3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30528#discussion_r145462098
X-GitHub-Login: bjornfor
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

Does this user need a shell? (I don't think I've seen that option being used for daemon users before.)
