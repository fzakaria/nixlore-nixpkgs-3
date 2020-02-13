From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperkit: init at 0.20190201
Date: Thu, 13 Feb 2020 23:10:02 +0000
Message-ID: <65357.rc379170300@nixpkgs.nixlore.dev>
In-Reply-To: <65357.patch.a97f9fa034cb@nixpkgs.nixlore.dev>
References: <65357@nixpkgs.nixlore.dev> <65357.patch.a97f9fa034cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65357#discussion_r379170300
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hyperkit/default.nix b/pkgs/applications/virtualization/hyperkit/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # 1. Don't use git to determine version
> +  # 2. Include dtrace probes
> +  prePatch = ''
> +    substituteInPlace Makefile \
> +      --replace 'shell git describe --abbrev=6 --dirty --always --tags' "v${version}" \
> +      --replace 'shell git rev-parse HEAD' "${src.rev}" \
> +      --replace 'PHONY: clean' 'PHONY:'
> +    make src/include/xhyve/dtrace.h

Won't this automatically happen [during the build anyways](https://github.com/moby/hyperkit/blob/97f091f9a65390123d96c6794a4b29190e04ce3d/Makefile#L158), so is this needed here?
