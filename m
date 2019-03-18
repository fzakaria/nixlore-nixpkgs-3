From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Mon, 18 Mar 2019 18:04:37 +0000
Message-ID: <55179.rc266572871@nixpkgs.nixlore.dev>
In-Reply-To: <55179.rc264947039@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.rc264947039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r266572871
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,217 @@
> [...]
> +    };
> +
> +  mkService = name: container: {
> +    wantedBy = [ "multi-user.target" ];
> +    after = [ "docker.service" "docker.socket" ];
> +    requires = [ "docker.service" "docker.socket" ];
> +    serviceConfig = {
> +      ExecStart = concatStringsSep " \\\n  " ([

This makes the output considerably prettier, with indented line continuations instead of one very long line.

```
ExecStart = /nix/store/foolkasdjflkasdflajd-blah/bin/foo \
  --bar \
  --baz=buz \
  --etc-etc-etc \
  --really-long-option=laksjdfklajfdkajdslkfalkdsfjalsdjfalkfdsajfdsla
```

versus

```
ExecStart = /nix/store/foolkasdjflkasdflajd-blah/bin/foo --bar --baz=buz --etc-etc-etc --really-long-option=laksjdfklajfdkajdslkfalkdsfjalsdjfalkfdsajfdsla
```
