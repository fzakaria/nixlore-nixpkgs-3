From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] resources: add patch for improved cgroup detection regex
Date: Sat, 02 Jan 2027 04:27:14 +0000
Message-ID: <584860.rc5120630036@nixpkgs.nixlore.dev>
In-Reply-To: <584860.rc5096029800@nixpkgs.nixlore.dev>
References: <584860@nixpkgs.nixlore.dev> <584860.rc5096029800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584860#discussion_r5120630036
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -74,6 +74,11 @@ stdenv.mkDerivation (finalAttrs: {
>      updateScript = nix-update-script { };
>    };
>  
> +  patches = [
> +    # https://gitlab.gnome.org/GNOME/Incubator/resources/-/merge_requests/719
> +    ./fix-cgroup-detection.patch

can you please squash commits
