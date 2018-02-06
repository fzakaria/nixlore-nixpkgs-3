From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq native_compute not working under NixOS
Date: Tue, 06 Feb 2018 15:51:54 +0000
Message-ID: <34657.c363465755@nixpkgs.nixlore.dev>
In-Reply-To: <34657@nixpkgs.nixlore.dev>
References: <34657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34657#issuecomment-363465755
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`propagatedBuildInputs` only come into play when building things that use the current derivation as a buildInput.  So they won't be "propagated" anywhere when installing, but for "reasons" would be available in the nix-shell command posted at the top.

Note that directly invoking paths from the nix-store as you do there (`$(nix-build ...)/bin/command`) is often not going to work, although usually it does.  The primary supported way to run things is to install them with nix-env or enter a shell with them as inputs.

Possible solutions:
* Indicate to coq at build-time where it can find these tools.  If that's not easily done/supported, a commonly used approach is using `makeWrapper` to wrap things with scripts that set PATH appropriately (other variables, such as LD_LIBRARY_PATH, are sometimes set).  Wrapped tools are "self-contained".
* Use `propagatedUserEnvPkgs`--this is a bit of a last resort but is straightforward as it basically says "install these packages when installing this".  The reason this is "last resort" is that it causes conflicts that otherwise wouldn't exist if things were properly self-contained.
