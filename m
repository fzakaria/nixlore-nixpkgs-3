From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Sun, 04 Mar 2018 15:51:44 +0000
Message-ID: <33132.rc172053508@nixpkgs.nixlore.dev>
In-Reply-To: <33132.rc159023231@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.rc159023231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r172053508
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcvrack/default.nix b/pkgs/applications/audio/vcvrack/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +  version = "0.5.1";
> +
> +  githubUser = "VCVRack";
> +
> +  # fetch source
> +  # ------------
> +  # need to use fetchgit here to pull submodules as well
> +  src = fetchgit {

@mrVanDalo, you can fetch the submodules by adding `fetchSubmodules = true;` to `fetchFromGitHub`.
