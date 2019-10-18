From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibftdi: init at 0.18.1
Date: Fri, 18 Oct 2019 18:45:09 +0000
Message-ID: <71286.rc336628604@nixpkgs.nixlore.dev>
In-Reply-To: <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
References: <71286@nixpkgs.nixlore.dev> <71286.patch.cbecbe7674e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71286#discussion_r336628604
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, libftdi1
> +, libusb1
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pylibftdi";
> +  version = "0.17.0";
> +  pythonAtLeast = "3"; # compatibility with httpserver

I think you want,
```suggestion
  disabled = pythonOlder "3"; # compatibility with httpserver
```
 pythonAtLeast is a function of shape `string -> bool`
