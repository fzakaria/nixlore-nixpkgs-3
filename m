From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchRepoProject: fixes; more options
Date: Sun, 26 Mar 2017 11:50:19 +0000
Message-ID: <24347.rc108058570@nixpkgs.nixlore.dev>
In-Reply-To: <24347.rc108057173@nixpkgs.nixlore.dev>
References: <24347@nixpkgs.nixlore.dev> <24347.rc108057173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24347#discussion_r108058570
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix
> @@ -1,27 +1,49 @@
> [...]
> -  + ${optionalString (repoRepoRev != "") " --repo-branch=${repoRepoRev}"}
> -  + ${optionalString (referenceDir != "") " --reference=${referenceDir}"}
> -  + ''
> +    repo init ${concatStringsSep " " repoInitFlags}
> +
>      repo sync --jobs=$NIX_BUILD_CORES --current-branch
> -    rm -rf $out/.repo
> +    ${optionalString createMirror "rm -rf $out/.repo"}

Whoops, that should be `!createMirror` :face_with_thermometer:
