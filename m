From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pythonPackages.salmon and dependencies
Date: Mon, 27 Nov 2017 18:59:16 +0000
Message-ID: <32097.rc153289992@nixpkgs.nixlore.dev>
In-Reply-To: <32097.rc153129540@nixpkgs.nixlore.dev>
References: <32097@nixpkgs.nixlore.dev> <32097.rc153129540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32097#discussion_r153289992
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -304,6 +308,8 @@ in {
>  
>    rhpl = if !isPy3k then callPackage ../development/python-modules/rhpl {} else throw "rhpl not supported for interpreter ${python.executable}";
>  
> +  salmon = callPackage ../development/python-modules/salmon { };

Hmm.. I think I disagree on this. Salmon is to email what Django is to websites. So, I think it should be a package instead of an application. In order to use Salmon, one must write Python modules to define configuration and handlers and apps. Salmon isn't an application that you just launch and it would work on its own. I think we should support both Python 2 and Python 3. I don't see any reason to make Salmon an app, is there some benefit in doing that?
