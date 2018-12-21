From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ecs-cli: init at 1.12.1
Date: Fri, 21 Dec 2018 03:39:30 +0000
Message-ID: <52605.rc243481440@nixpkgs.nixlore.dev>
In-Reply-To: <52605.patch.8cb8b2be91c4@nixpkgs.nixlore.dev>
References: <52605@nixpkgs.nixlore.dev> <52605.patch.8cb8b2be91c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52605#discussion_r243481440
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/amazon-ecs-cli/default.nix b/pkgs/tools/virtualization/amazon-ecs-cli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ECS_CLI.html;
> +    description = "The Amazon ECS command line interface";
> +    longDescription = "The Amazon Elastic Container Service (Amazon ECS) command line interface (CLI) provides high-level commands to simplify creating, updating, and monitoring clusters and tasks from a local development environment.";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ Scriptkiddi ];
> +    platforms = platforms.unix;

This should be ```platforms = [ "x86_64-linux" ];```
