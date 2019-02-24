From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Initialize python pyviz stack and intake
Date: Sun, 24 Feb 2019 17:05:40 +0000
Message-ID: <56303.rc259630314@nixpkgs.nixlore.dev>
In-Reply-To: <56303.rc259628637@nixpkgs.nixlore.dev>
References: <56303@nixpkgs.nixlore.dev> <56303.rc259628637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56303#discussion_r259630314
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.5.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "8a7f803f06083d4106d55387d2daa32c12b5e376c3616b0e2da8b8a87a27d74a";
> +  };
> +
> +  buildInputs = [ cffi snappy ];

`from __future__ import absolute_import` inside the test script does not do the trick sadly. Reminder to myself: learn more about Python's `import`.
Maybe @FRidh has some insight into this?
