From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 14 Nov 2019 21:16:53 +0000
Message-ID: <73389.rc346549860@nixpkgs.nixlore.dev>
In-Reply-To: <73389.rc346435765@nixpkgs.nixlore.dev>
References: <73389@nixpkgs.nixlore.dev> <73389.rc346435765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73389#discussion_r346549860
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "4.3.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0hz7rcz7l391n8ixcwvqw3iq5bx26fk9l5c6xxymv036zm3r9pnh";
> +  };
> +
> +  doCheck = true;

sure, but bumps in libxml2Python, pycurl or any of their dependencies may break this package.

The tests are to verify that the package is usable beyond a, "think so"
