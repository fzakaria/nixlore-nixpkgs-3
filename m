From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Thu, 29 Nov 2018 19:58:55 +0000
Message-ID: <51025.c442972520@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-442972520
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By modifying the commands launched for the `channelSources` and testing two or three things, I realized that the `pkgs.path` (or `cleanSource pkgs.path`) could not be visited by the builder, and when I used `readlink -f` on it the script would stop (with no error).

```nix
channelSources = pkgs.runCommand "nixos-${config.system.nixos.version}"
	{ }
	''
		mkdir -p $out

		echo ------
		echo "Get the nixpkgs path"
		echo ${nixpkgs}

		echo "List files"
		ls ${nixpkgs}
		# It does not give me the content of the folder, as any other package would do.

		# Example
		echo "List file in any-other-package"
		ls ${pkgs.coreutils}

		echo "Follow symlink"
		readlink -f ${nixpkgs}
		echo ------
	'';
```

Then, when I look after the build (outside the builder) the symlink points me to the right place. I suppose that the error comes from the fact that the symlink does not yet point to anything during the build.
