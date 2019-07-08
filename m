From: "simon-weber" <simon-weber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: newly-enabled tests all fail
Date: Mon, 08 Jul 2019 00:42:41 +0000
Message-ID: <64416.c509044322@nixpkgs.nixlore.dev>
In-Reply-To: <64416@nixpkgs.nixlore.dev>
References: <64416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64416#issuecomment-509044322
X-GitHub-Login: simon-weber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, `nix-build --option sandbox false --check '<nixpkgs>' -A duplicity` works. The tests all passed after ~6 minutes.

I'm relatively new to nix and mostly interacting with it through nixops. Reading the sandbox docs I'm surprised I haven't run into issues with it yet: I don't run nixops or nix as root and haven't configured anything around build-users-group. Running eg `sudo $(which nix-build) ...` complains about build-users-group and the nix search path, as is probably expected.

Does that mean my local configuration is just an invalid one? Or is there something more going on here?
