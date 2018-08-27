From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Mon, 27 Aug 2018 07:39:20 +0000
Message-ID: <45644.rc212890032@nixpkgs.nixlore.dev>
In-Reply-To: <45644.rc212889854@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.rc212889854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r212890032
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_shutil_which/default.nix b/pkgs/development/python-modules/backports_shutil_which/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "16sa3adkf71862cb9pk747pw80a2f1v5m915ijb4fgj309xrlhyx";
> +  };
> +
> +  # Tests fail: "ValueError: underlying buffer has been detached"
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Backport of shutil.which from Python 3.3";

should be fine: https://github.com/minrk/backports.shutil_which/blob/master/backports/shutil_which.py#L75
