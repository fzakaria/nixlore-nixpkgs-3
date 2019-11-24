From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-registry: port test to python test-driver
Date: Sun, 24 Nov 2019 14:23:44 +0000
Message-ID: <74033.rc349926858@nixpkgs.nixlore.dev>
In-Reply-To: <74033.rc349923173@nixpkgs.nixlore.dev>
References: <74033@nixpkgs.nixlore.dev> <74033.rc349923173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74033#discussion_r349926858
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-registry.nix b/nixos/tests/docker-registry.nix
> @@ -28,36 +28,34 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
> +        "curl -fsS -X DELETE registry:8080/v2/scratch/manifests/$(curl -fsS -I -H\"Accept: application/vnd.docker.distribution.manifest.v2+json\" registry:8080/v2/scratch/manifests/latest | grep Docker-Content-Digest | sed -e 's/Docker-Content-Digest: //' | tr -d '\\r')"
> +    )
> +
> +    registry.systemctl("start docker-registry-garbage-collect.service")
> +    registry.wait_until_fails("systemctl status docker-registry-garbage-collect.service")
> +    registry.wait_for_unit("docker-registry.service")
> +
> +    registry.fail("ls -l /var/lib/docker-registry/docker/registry/v2/blobs/sha256/*/*/data")

Well it is checking for glob'ed files and since that hasn't been changed in this PR I think it's fine and can be improved at a later stage.
