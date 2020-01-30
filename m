From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cirq: init at 0.6.1
Date: Thu, 30 Jan 2020 19:25:30 +0000
Message-ID: <78779.rc373146695@nixpkgs.nixlore.dev>
In-Reply-To: <78779.rc373092551@nixpkgs.nixlore.dev>
References: <78779@nixpkgs.nixlore.dev> <78779.rc373092551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78779#discussion_r373146695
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

pythonProtobuf in repo is 3.7.1, but this requires protobuf==3.8.0 (https://github.com/quantumlib/Cirq/blob/0882abb751005191f12d9bae410c9851ea705041/requirements.txt#L9). I didn't know if bumping protobuf would break other packages, so I thought that rebuilding pyProtobuf with protobuf3_8 would be better. It's locked there here (in python-packages.nix): https://github.com/drewrisinger/nixpkgs/blob/512b5d392cbed4a2129f37ba3a40d70e7704b4e8/pkgs/top-level/python-packages.nix#L1825-L1828

I guess other option is bumping pythonPackages.protobuf -> 3.8.0
