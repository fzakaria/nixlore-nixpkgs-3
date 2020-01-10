From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbed-cli: 1.9.1 -> 1.10.2
Date: Fri, 10 Jan 2020 21:28:50 +0000
Message-ID: <68947.rc365437436@nixpkgs.nixlore.dev>
In-Reply-To: <68947.patch.d1b9c0121098@nixpkgs.nixlore.dev>
References: <68947@nixpkgs.nixlore.dev> <68947.patch.d1b9c0121098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68947#discussion_r365437436
X-GitHub-Login: rvolosatovs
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

So basically `mbed-cli` tries to run `pip` to install project dependencies.
Essentially all projects using this application will have a dependency on `mbed-os`, and so the following is a list of most of it's dependencies(https://github.com/ARMmbed/mbed-os/blob/master/requirements.txt) - the rest do not have a Nix package.
Not fancy and will probably break if the `mbed-os` dependencies change.

My idea is that users could set up `venv` with the missing dependencies and then use the `mbed-cli` package with the rest.

Any (simple) idea how to handle this better?
