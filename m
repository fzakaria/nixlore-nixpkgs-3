From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.google-oslogin: port to python
Date: Sun, 24 Nov 2019 10:40:49 +0000
Message-ID: <74002.rc349915426@nixpkgs.nixlore.dev>
In-Reply-To: <74002.patch.cfaaa524e3bc@nixpkgs.nixlore.dev>
References: <74002@nixpkgs.nixlore.dev> <74002.patch.cfaaa524e3bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74002#discussion_r349915426
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/google-oslogin/default.nix b/nixos/tests/google-oslogin/default.nix
> @@ -15,38 +22,49 @@ in {
> [...]
> +    server.wait_for_unit("mock-google-metadata.service")
> +    server.wait_for_open_port(80)
>  
>      # mockserver should return a non-expired ssh key for both mockuser and mockadmin
> -    $server->succeed('${pkgs.google-compute-engine-oslogin}/bin/google_authorized_keys mockuser | grep -q "${snakeOilPublicKey}"');
> -    $server->succeed('${pkgs.google-compute-engine-oslogin}/bin/google_authorized_keys mockadmin | grep -q "${snakeOilPublicKey}"');
> +    server.succeed(
> +        '${pkgs.google-compute-engine-oslogin}/bin/google_authorized_keys mockuser | grep -q "${snakeOilPublicKey}"'

You could let this into the test script as some variable, as we only want to access this particular executable.
