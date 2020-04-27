From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycoin: init at 0.90.20200322
Date: Mon, 27 Apr 2020 14:54:21 +0000
Message-ID: <85994.rc415883152@nixpkgs.nixlore.dev>
In-Reply-To: <85994.r401033504@nixpkgs.nixlore.dev>
References: <85994@nixpkgs.nixlore.dev> <85994.r401033504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85994#discussion_r415883152
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycoin/hardcode-gnupg-path.patch b/pkgs/development/python-modules/pycoin/hardcode-gnupg-path.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/pycoin/cmds/tx.py
> ++++ b/pycoin/cmds/tx.py
> +@@ -230,7 +230,7 @@ def create_parser():
> + 
> + 
> + def replace_with_gpg_pipe(args, f):
> +-    gpg_args = ["gpg", "-d"]
> ++    gpg_args = ["@gnupg@/bin/gpg", "-d"]

Could you just add ``gnupg`` to the path?
