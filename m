From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 1.8.1 -> 2.1.0
Date: Fri, 22 Mar 2019 22:28:36 +0000
Message-ID: <57988.rc268358099@nixpkgs.nixlore.dev>
In-Reply-To: <57988.patch.69f2787af9b2@nixpkgs.nixlore.dev>
References: <57988@nixpkgs.nixlore.dev> <57988.patch.69f2787af9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57988#discussion_r268358099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -673,6 +673,11 @@ in
>  
>    bonfire = callPackage ../tools/misc/bonfire { };
>  
> +  buildbot = with python3Packages; toPythonApplication buildbot;
> +  buildbot-ui = with python3Packages; toPythonApplication buildbot-ui;
> +  buildbot-full = with python3Packages; toPythonApplication buildbot-full;
> +  buildbot-worker = with python3Packages; toPythonApplication buildbot-worker;

No `buildbot-full` and `buildbot`-pkg`? I must admit I have no idea what the difference is.
