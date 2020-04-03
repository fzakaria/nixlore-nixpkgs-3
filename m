From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add check mariadb galera cluster
Date: Fri, 03 Apr 2020 15:08:08 +0000
Message-ID: <84136.rc403073118@nixpkgs.nixlore.dev>
In-Reply-To: <84136.rc403069409@nixpkgs.nixlore.dev>
References: <84136@nixpkgs.nixlore.dev> <84136.rc403069409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84136#discussion_r403073118
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mariadb-galera.nix b/nixos/tests/mysql/mariadb-galera.nix
> @@ -0,0 +1,290 @@
> [...]
> +
> +in {
> +  name = "mariadb-galera";
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ izorkin ];
> +  };
> +
> +  nodes = {

Also, we might want to add a textual comment describing how the cluster is set up and what things are tested, so others can see what this test tries to test just by looking at the comment.
