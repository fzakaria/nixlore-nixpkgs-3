From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Thu, 01 Mar 2018 07:49:17 +0000
Message-ID: <36108.rc171482602@nixpkgs.nixlore.dev>
In-Reply-To: <36108.rc171158685@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev> <36108.rc171158685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#discussion_r171482602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/appdaemon/default.nix b/pkgs/development/python-modules/appdaemon/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, fetchPypi
> +, aiohttp, aiohttp-jinja2, astral, async, bcrypt, configparser, daemonize
> +, feedparser, iso8601, jinja2, pyyaml, requests, sseclient
> +, voluptuous, websocket-client, yarl }:
> +
> +buildPythonPackage rec {
> +  pname = "appdaemon";
> +  version = "3.0.0b3";

That will probably be a problem in the future as well. However, I think AppDaemon is never used as a library even though the `import` statements on http://appdaemon.readthedocs.io/en/stable/APPGUIDE.html suggest otherwise. These apps that import the `homeassistant.appdaemon` module are not executables on their own but imported by AppDaemon.

This means we can move `appdaemon` oy of `pythonPackages` without a problem. You might want to create an `appdaemon.nix` file in the `servers/home-assistant` directory.
Then, we can pin the versions of AppDaemon's dependencies to whatever is needed, just like in https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/default.nix.

I leave choosing the beta or the stable version up to you :)
