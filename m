From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Thu, 20 Aug 2020 16:18:50 +0000
Message-ID: <49413.rc474107428@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473927234@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473927234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r474107428
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [
> +    workaround-opencollective-buildfailures
> +    makeWrapper
> +    nodePackages.node-pre-gyp
> +  ];
> +
> +  preRebuild = ''
> +    patch -p1 <<<"${builtins.readFile ./epgstation.patch}"

`preRebuild` is the closest thing to `patchPhase` for node2nix packages. I've renamed the patch filename to a more descriptive one. I'll push the changes once I'm done fixing other parts of this PR.
