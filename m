From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openems: init at 0.35.0
Date: Sat, 19 Oct 2019 16:07:14 +0000
Message-ID: <69262.rc336743225@nixpkgs.nixlore.dev>
In-Reply-To: <69262.patch.b99ce3e251f8@nixpkgs.nixlore.dev>
References: <69262@nixpkgs.nixlore.dev> <69262.patch.b99ce3e251f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69262#discussion_r336743225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-csxcad/default.nix b/pkgs/development/python-modules/python-csxcad/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "thliebig";
> +    repo = "CSXCAD";
> +    rev = "55899d0fc3dbfc2eb3ec60af9783925926e661a9";
> +    sha256 = "18h10575c8k0bx7l0pk5ksqfc1vvnsg98br2987y8x4jmrw2jy50";
> +  };
> +
> +  postUnpack = "sourceRoot+=/python; echo source root reset to $sourceRoot";

```suggestion
  sourceRoot = "source/python";
```
