From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 14 Nov 2019 11:48:47 +0000
Message-ID: <73372.rc346268709@nixpkgs.nixlore.dev>
In-Reply-To: <73372.patch.05a12e678c2f@nixpkgs.nixlore.dev>
References: <73372@nixpkgs.nixlore.dev> <73372.patch.05a12e678c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73372#discussion_r346268709
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0hz7rcz7l391n8ixcwvqw3iq5bx26fk9l5c6xxymv036zm3r9pnh";
> +  };
> +
> +  doCheck = false;
> +
> +  buildInputs = with pkgs.python37Packages; [

Python packages are not often in `buildInputs`. This would imply the Python packages in this list are only needed during build-time and not run-time. Is that correct?
