From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cirq: init at 0.6.1
Date: Thu, 30 Jan 2020 20:57:44 +0000
Message-ID: <78779.rc373189728@nixpkgs.nixlore.dev>
In-Reply-To: <78779.rc373092551@nixpkgs.nixlore.dev>
References: <78779@nixpkgs.nixlore.dev> <78779.rc373092551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78779#discussion_r373189728
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    google_api_python_client
> +    numpy
> +    matplotlib
> +    networkx
> +    pandas
> +    (pythonProtobuf.override { protobuf = protobuf; })

I think it would be good to at least investigate *why* the main protobuf is still at 3.7. If there's no good reason, better to bump it than to accumulate a bunch of special cases.
