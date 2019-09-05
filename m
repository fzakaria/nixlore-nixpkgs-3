From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Thu, 05 Sep 2019 21:36:17 +0000
Message-ID: <67942.rc321493932@nixpkgs.nixlore.dev>
In-Reply-To: <67942.rc320899404@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev> <67942.rc320899404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r321493932
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -151,12 +151,6 @@ in
>  
>      system.build.binsh = pkgs.bashInteractive;
>  
> -    # Set session variables in the shell as well. This is usually
> -    # unnecessary, but it allows changes to session variables to take
> -    # effect without restarting the session (e.g. by opening a new
> -    # terminal instead of logging out of X11).

I ended up restoring this code since the existing semantics of `environment.sessionVariables` works fine for this PR. The PR only needs the new `environment.profileRelativeSessionVariables` option.
