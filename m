From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: init at 1107
Date: Fri, 05 Apr 2019 16:05:00 +0000
Message-ID: <58994.rc272651594@nixpkgs.nixlore.dev>
In-Reply-To: <58994.rc272445216@nixpkgs.nixlore.dev>
References: <58994@nixpkgs.nixlore.dev> <58994.rc272445216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58994#discussion_r272651594
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
> @@ -0,0 +1,107 @@
> [...]
> +      runHook postBuild
> +    '';
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      # Correct sublime_merge.desktop to exec 'sublime_merge' instead of /opt/sublime_merge
> +      substituteInPlace "sublime_merge.desktop" --replace "/opt/sublime_merge/sublime_merge" "$out/sublime_merge"

I guess there isn't really a good reason. I've removed this line and changed the substitution below as suggested.

My thinking was to try to leave the bin derivation in as correct of a state as possible, without any incorrect paths, even though it is only used by the wrapper derivation. But I guess the wrapper derivation will always have to do another substitution anyway so it doesn't really matter.
