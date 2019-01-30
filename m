From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.just-start: init at 2018-10-25
Date: Wed, 30 Jan 2019 07:38:32 +0000
Message-ID: <54907.rc252143199@nixpkgs.nixlore.dev>
In-Reply-To: <54907.r197936408@nixpkgs.nixlore.dev>
References: <54907@nixpkgs.nixlore.dev> <54907.r197936408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54907#discussion_r252143199
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/just-start/default.nix b/pkgs/development/python-modules/just-start/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  LC_ALL = "C.UTF-8";
> +
> +  # Fails with message complaining about our fake $HOME
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "An app to defeat procrastination (terminal pomodoro w/taskwarrior)";

If it's an application, why put it in `pythonPackages`?
