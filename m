From: "binaryphile" <binaryphile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Datadog: package update + module refactoring
Date: Fri, 18 Aug 2017 13:19:01 +0000
Message-ID: <26350.rc133956338@nixpkgs.nixlore.dev>
In-Reply-To: <26350.patch.fabc6d1ef97b@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev> <26350.patch.fabc6d1ef97b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350#discussion_r133956338
X-GitHub-Login: binaryphile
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

I think that defining the inclusion of package dependencies only in the configuration of nixos modules goes against the design of nix.  Nix doesn't exist only in the context of nixos and never has.  For those not using nixos (such as myself), the removal of this dependency effectively breaks the dd-agent package since the basic components such as network and core no longer work.  That has the effect of breaking a working package for existing users.  I would ask that this not be merged without finding a way not to do that.
