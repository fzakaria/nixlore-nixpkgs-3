From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 3.1.0 -> 3.3.1
Date: Sun, 20 Oct 2019 19:56:31 +0000
Message-ID: <71453.rc336794266@nixpkgs.nixlore.dev>
In-Reply-To: <71453.rc336794073@nixpkgs.nixlore.dev>
References: <71453@nixpkgs.nixlore.dev> <71453.rc336794073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71453#discussion_r336794266
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -1,29 +1,29 @@
> [...]
> -  '';
> +  # they changed how the version is injected, not sure how to bump the version
> +  #buildFlagsArray = let t = "sigs.k8s.io/kustomize/v3/pkg/commands/misc"; in ''
> +  #  -ldflags=
> +  #    -s -X sigs.k8s.io/kustomize/kustomize/v3/internal/commands.version=${version}
> +  #       -X ${t}.gitCommit=${rev}
> +  #       -X ${t}.buildDate=unknown
> +  #'';

still wrong though:
```
[12:55:59] jon@jon-desktop /home/jon/projects/nixpkgs (bump-kustomize)
$ ./result/bin/kustomize version
Version: {Version:unknown GitCommit:$Format:%H$ BuildDate:1970-01-01T00:00:00Z GoOs:linux GoArch:amd64}
```
