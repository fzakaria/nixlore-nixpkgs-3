From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fly: init at 5.3.0
Date: Sat, 13 Jul 2019 19:54:27 +0000
Message-ID: <64714.rc303216977@nixpkgs.nixlore.dev>
In-Reply-To: <64714.patch.9e465d2f60ea@nixpkgs.nixlore.dev>
References: <64714@nixpkgs.nixlore.dev> <64714.patch.9e465d2f60ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64714#discussion_r303216977
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/fly/default.nix b/pkgs/development/tools/continuous-integration/fly/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # The fly.bash file included with this derivation can be replaced by a
> +  # call to `fly completion bash` once the `completion` subcommand has
> +  # made it into a release. Similarly, `fly completion zsh` will provide
> +  # zsh completions. https://github.com/concourse/concourse/pull/4012
> +  postInstall = ''
> +    install -D -m 444 ${
> +      writeText "fly.bash" (builtins.readFile ./fly.bash)
> +    } $out/share/bash-completion/completions/fly

```suggestion
    install -D -m 444 fly.bash $out/share/bash-completion/completions/fly
```
