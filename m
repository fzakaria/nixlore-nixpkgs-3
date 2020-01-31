From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cirq: init at 0.6.1
Date: Fri, 31 Jan 2020 20:38:35 +0000
Message-ID: <78779.rc373675189@nixpkgs.nixlore.dev>
In-Reply-To: <78779.rc373092551@nixpkgs.nixlore.dev>
References: <78779@nixpkgs.nixlore.dev> <78779.rc373092551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78779#discussion_r373675189
X-GitHub-Login: drewrisinger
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

Fair. But tests pass with default protobuf (3.7), so I'm not going to worry about it. I didn't see any notes in 985b9e47b8f4e96fcf4dc691e69e7813827b7ee5 (last bump) about why it was bumped.
