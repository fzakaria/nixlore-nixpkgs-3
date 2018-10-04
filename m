From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskell: init at 1.3.2
Date: Thu, 04 Oct 2018 15:19:29 +0000
Message-ID: <47866.rc222713804@nixpkgs.nixlore.dev>
In-Reply-To: <47866.patch.508d2dbd687c@nixpkgs.nixlore.dev>
References: <47866@nixpkgs.nixlore.dev> <47866.patch.508d2dbd687c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47866#discussion_r222713804
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/taskell/default.nix b/pkgs/applications/misc/taskell/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "taskell";
> +    rev = version;
> +    inherit sha256;
> +  };
> +
> +  postPatch = ''${haskellPackages.hpack}/bin/hpack'';
> +
> +  # basically justStaticExecutables; TODO: use justStaticExecutables

Dunno what we should do about this. I tried for about 5 minutes to get it to run with `haskellPackages.callPackage`, but just copying the arguments was easier. Would be nicer if we could use `justStaticExecutables`.
