From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Add plasma-phone package
Date: Tue, 26 Mar 2019 15:13:56 +0000
Message-ID: <58370.rc269156911@nixpkgs.nixlore.dev>
In-Reply-To: <58370.patch.47b782b42f35@nixpkgs.nixlore.dev>
References: <58370@nixpkgs.nixlore.dev> <58370.patch.47b782b42f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58370#discussion_r269156911
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
> @@ -234,6 +234,14 @@
> [...]
>    };
> +  # TODO: Change to use "${mirror}" once available
> +  plasma-phone = {
> +     version = "5.14.5";
> +     src = fetchurl {
> +       url = "https://invent.kde.org/kde/plasma-phone-components/-/archive/master/plasma-phone-components-master.tar.gz";
> +       sha256 = "0jmw0c2pj4dmak1w49r4lwwg3c4zvgn5d3h3ihrzksh23ni7kb3b";
> +     };

(Nothing to do right now, but to be done eventually before merging.)

Their `invent` platform is a GitLab server, `fetchFromGitLab` should be used to fetch their tarballs since revision tarballs, from most repo hosting systems, might eventually change as they are generated, making the sha256 unstable.
