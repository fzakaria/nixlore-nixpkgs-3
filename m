From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 14 Nov 2019 21:12:25 +0000
Message-ID: <73389.rc346547989@nixpkgs.nixlore.dev>
In-Reply-To: <73389.rc346435765@nixpkgs.nixlore.dev>
References: <73389@nixpkgs.nixlore.dev> <73389.rc346435765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73389#discussion_r346547989
X-GitHub-Login: jficz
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

Github sources is a Java-based code generator which does not directly contain any tests other than those included in the build/generate process therefore it is safe to assume that the product (i.e. the PyPi lib) is already tested. This is also supported by the fact that what is on PyPi is actually a tagged release.

What's the point of more tests, especially when they're not directly provided by upstream in the first place?

There are many PyPi packages in nixpkgs with no tests.
