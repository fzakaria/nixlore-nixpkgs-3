From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apt-dater: init at 1.0.3
Date: Wed, 29 Nov 2017 18:25:27 +0000
Message-ID: <32175.rc153873710@nixpkgs.nixlore.dev>
In-Reply-To: <32175.patch.caa76194854e@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev> <32175.patch.caa76194854e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175#discussion_r153873710
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apt-dater/default.nix b/pkgs/tools/package-management/apt-dater/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    substituteInPlace configure.ac --replace "/usr/bin/screen" "${screen}/bin/screen"
> +  '';
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.ibh.de/apt-dater/;
> +    description = "provides an ncurses frontend for managing package updates on a large number of remote hosts using SSH";

IMHO this is a bit long for a description. I'd suggest something like the description on their [github](https://github.com/DE-IBH/apt-dater): "Terminal-based remote package update manager". You can keep this description inside `longDescription`.
