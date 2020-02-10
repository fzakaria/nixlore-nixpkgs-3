From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python3 Packages - digi-xbee and srp
Date: Mon, 10 Feb 2020 07:39:31 +0000
Message-ID: <79688.rc376902833@nixpkgs.nixlore.dev>
In-Reply-To: <79688.patch.f839c63392cd@nixpkgs.nixlore.dev>
References: <79688@nixpkgs.nixlore.dev> <79688.patch.f839c63392cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79688#discussion_r376902833
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digi-xbee/default.nix b/pkgs/development/python-modules/digi-xbee/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  propagatedBuildInputs = [ pyserial srp ];
> +
> +  # Package doesn't distribute tests.
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Python library to interact with Digi International's XBee radio frequency modules.";
> +    homepage = https://github.com/digidotcom/xbee-python;

```suggestion
    homepage = "https://github.com/digidotcom/xbee-python";
```
