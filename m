From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Sat, 08 Sep 2018 16:07:56 +0000
Message-ID: <45644.rc216134118@nixpkgs.nixlore.dev>
In-Reply-To: <45644.rc216133388@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.rc216133388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r216134118
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libagent/default.nix b/pkgs/development/python-modules/libagent/default.nix
> @@ -16,7 +17,8 @@ buildPythonPackage rec {
>      trezor mnemonic ledgerblue

I hadn't touched that part so I don't know. I checked `setup.py` here: https://github.com/romanz/trezor-agent/blob/master/setup.py#L17
It looks like they should be in `propagatedBuildInputs` and also there are some unnecessary dependencies. I'll fix those.
