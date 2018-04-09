From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/docker-registry: add configuration options to support image deletions
Date: Mon, 09 Apr 2018 06:39:35 +0000
Message-ID: <37871.rc179998762@nixpkgs.nixlore.dev>
In-Reply-To: <37871.patch.afd3136e8efe@nixpkgs.nixlore.dev>
References: <37871@nixpkgs.nixlore.dev> <37871.patch.afd3136e8efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37871#discussion_r179998762
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-registry.nix b/nixos/tests/docker-registry.nix
> @@ -43,7 +44,20 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
> +    $registry->waitUntilFails("systemctl status docker-registry-garbage-collect.service");
> +    $registry->waitForUnit("docker-registry.service");
> +
> +    $registry->fail(
> +      'ls -l /var/lib/docker-registry/docker/registry/v2/blobs/sha256/*/*/data'
> +    );
> +
> +    $client1->succeed("docker push registry:8080/scratch");

Why are you pushing the image again?
Wouldn't be sufficient to do this test just before starting the garbage collector (around line 40)?
