From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Thu, 25 Apr 2019 18:22:41 +0000
Message-ID: <60198.rc278674802@nixpkgs.nixlore.dev>
In-Reply-To: <60198.rc278495550@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.rc278495550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r278674802
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
> @@ -91,6 +91,12 @@ let
>  
>      doCheck = false; # fails, requires dbus daemon
>  
> +    passthru = {
> +      updateScript = gnome3.updateScript {

Yeah haha, I had my suspicions that it wouldn't work. Thanks for the patch, I just had to fix some small things!
