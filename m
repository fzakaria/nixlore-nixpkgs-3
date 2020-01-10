From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbed-cli: 1.9.1 -> 1.10.2
Date: Fri, 10 Jan 2020 21:55:03 +0000
Message-ID: <68947.rc365445831@nixpkgs.nixlore.dev>
In-Reply-To: <68947.rc365437436@nixpkgs.nixlore.dev>
References: <68947@nixpkgs.nixlore.dev> <68947.rc365437436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68947#discussion_r365445831
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mbed-cli/default.nix b/pkgs/development/tools/mbed-cli/default.nix
> @@ -1,22 +1,56 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    mbed-os-tools
> +    pip
> +    pyserial
> +
> +    # Some of mbed-os dependencies.

however, for the update story, I don't think that would be a supported usecase as it expects to be able to write to site-packages
