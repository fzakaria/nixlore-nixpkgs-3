From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 1.8.1 -> 2.1.0
Date: Fri, 22 Mar 2019 22:38:06 +0000
Message-ID: <57988.rc268359671@nixpkgs.nixlore.dev>
In-Reply-To: <57988.rc268358099@nixpkgs.nixlore.dev>
References: <57988@nixpkgs.nixlore.dev> <57988.rc268358099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57988#discussion_r268359671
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

No idea how I overlooked that :)
