From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.qiskit: 0.17.0 -> 0.18.2
Date: Fri, 24 Apr 2020 13:44:51 +0000
Message-ID: <84943.rc414587324@nixpkgs.nixlore.dev>
In-Reply-To: <84943.rc414243010@nixpkgs.nixlore.dev>
References: <84943@nixpkgs.nixlore.dev> <84943.rc414243010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84943#discussion_r414587324
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/retworkx/default.nix b/pkgs/development/python-modules/retworkx/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +in
> +buildPythonPackage rec {
> +  pname = "retworkx";
> +  version = rx-version;
> +  format = "wheel";
> +
> +  disabled = pythonOlder "3.5" || pythonAtLeast "3.9"; # compiled versions only included for 3.5 <= py <= 3.8

Yeah, I tried doing that in https://github.com/NixOS/nixpkgs/pull/84945 before I gave up. It gets messy and requires a lot of other modules, which themselves require the Rust nightly build which then requires an overlay of nixpkgs...
