From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mindustry: init
Date: Tue, 24 Nov 2020 23:08:44 +0000
Message-ID: <85634.rc529983872@nixpkgs.nixlore.dev>
In-Reply-To: <85634.patch.90cb761dcae4@nixpkgs.nixlore.dev>
References: <85634@nixpkgs.nixlore.dev> <85634.patch.90cb761dcae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85634#discussion_r529983872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mindustry.nix b/nixos/tests/mindustry.nix
> @@ -0,0 +1,25 @@
> [...]
> +        server.wait_for_unit("mindustry.service")
> +        server.wait_for_open_port(6567)
> +
> +    with subtest("should display version"):
> +        server.succeed('echo "version" | nc -w1 127.0.0.1 6859')
> +        server.succeed('journalctl -u mindustry | grep -q -i "${pkgs.mindustry-server.version}"')
> +  '';
> +

```suggestion
  '';
```
