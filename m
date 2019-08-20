From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 16:58:23 +0000
Message-ID: <65480.rc315799884@nixpkgs.nixlore.dev>
In-Reply-To: <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315799884
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +mkDerivation rec {
> +  version = "0.9.1";
> +  pname = "syncthingtray";
> +
> +  src = fetchFromGitHub {
> +    owner  = "Martchus";
> +    repo   = pname;

I'd personally not use `pname` here. Its not at all important and a matter of taste, but I'll explain my reasoning anyway and you can change it if you agree (or don't).

I think there's a difference between values that just happen to be the same and values that refer to the same concept. I prefer to only use the same variable in the second case. The simple litmus test is to ask yourself "do these two concepts change together?", which is not the case here. In the future we may want to change the package name (although that's rare), but the repo would presumably remain the same. Or we may want to move to a fork with a different repository name, but the package name should remain the same. So I'd just write `repo = "synthingtray"`.

Also I think you shouldn't vertically align on equal signs, as it just messes with git diffs and merges. But this is part of the "my personal opinion, feel free to ignore" rant ;)
