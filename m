From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.docker-tools: Port to Python
Date: Thu, 13 Feb 2020 23:38:15 +0000
Message-ID: <80048.rc379179700@nixpkgs.nixlore.dev>
In-Reply-To: <80048.rc379122151@nixpkgs.nixlore.dev>
References: <80048@nixpkgs.nixlore.dev> <80048.rc379122151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80048#discussion_r379179700
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -1,87 +1,129 @@
> [...]
> +  testScript = with pkgs.dockerTools; ''
> +    docker.wait_for_unit("sockets.target")
> +
> +    with subtest("Ensure Docker images use a stable date by default"):
> +        docker.succeed(
> +            "docker load --input='${examples.bash}'"
> +        )
> +        assert "1970-01-01T00:00:01Z" in docker.succeed(

I think it's fine.

Python is really annoying with dates. This would require something like this:

```
from datetime import datetime
import pytz # external python module

datetime.fromtimestamp(1, tz=tzinfo.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
```

I'd prefer to just keep the string ;-)
