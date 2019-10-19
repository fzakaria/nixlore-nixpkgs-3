From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openems: init at 0.35.0
Date: Sat, 19 Oct 2019 16:07:51 +0000
Message-ID: <69262.rc336743253@nixpkgs.nixlore.dev>
In-Reply-To: <69262.patch.6b8a978a80e8@nixpkgs.nixlore.dev>
References: <69262@nixpkgs.nixlore.dev> <69262.patch.6b8a978a80e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69262#discussion_r336743253
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openems/default.nix b/pkgs/development/python-modules/python-openems/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "thliebig";
> +    repo = "openEMS";
> +    rev = "ffcf5ee0a64b2c64be306a3154405b0f13d5fbba";
> +    sha256 = "1c8wlv0caxlhpicji26k93i9797f1alz6g2kc3fi18id0b0bjgha";
> +  };
> +
> +  postUnpack = "sourceRoot+=/python; echo source root reset to $sourceRoot";

sourceRoot = "source/python";
