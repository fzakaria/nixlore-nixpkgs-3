From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Datadog: package update + module refactoring
Date: Fri, 18 Aug 2017 14:19:28 +0000
Message-ID: <26350.rc133970142@nixpkgs.nixlore.dev>
In-Reply-To: <26350.rc133956338@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev> <26350.rc133956338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350#discussion_r133970142
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/default.nix b/pkgs/tools/networking/dd-agent/default.nix
> @@ -26,61 +33,158 @@ let
> [...]
>  
>    buildInputs = [
>      python
>      unzip
>      makeWrapper
> -    pythonPackages.requests
> -    pythonPackages.psycopg2
> -    pythonPackages.psutil

The idea behind the removal of these was that they are not strictly necessary. They were simply the "defaults". NixOS service happens to provide these defaults but there's nothing stopping the user from adding these and any other packages back into dd-agent with an override whereas it's much more difficult to opt out of these from the service side of things.

Having said that maybe dd-agent expression itself should be more configurable with these things enabled by default and the service could flip things that way. Seems ugly to me though…
