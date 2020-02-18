From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Tue, 18 Feb 2020 15:01:45 +0000
Message-ID: <80037.rc380727096@nixpkgs.nixlore.dev>
In-Reply-To: <80037.rc379359796@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.rc379359796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r380727096
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/snipe-it/02-display-framework-errors.patch b/pkgs/servers/web-apps/snipe-it/02-display-framework-errors.patch
> @@ -0,0 +1,19 @@
> [...]
> +index 04f0e4a..2a99071 100644
> +--- a/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php
> ++++ b/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php
> +@@ -115,10 +115,14 @@ class Kernel implements KernelContract
> +
> +             $response = $this->sendRequestThroughRouter($request);
> +         } catch (Exception $e) {
> ++            die("{$e->getMessage()} {$e->getTraceAsString()}");

I disable this patch by default because I agree, we would not want to leak call traces like this. 

However, if Laravel fails to bootstrap itself (due to a syntax error in the configuration file, or missing PHP extension, or incorrect database credentials) then that manifests itself as an exception that only says `class "Log" not found`, which is really painful to debug.

This patch implements the solution [from this blog post](https://sebastiandedeyne.com/debugging-the-dreaded-class-log-does-not-exist-error-in-laravel/). 

There are lots of bug reports like laravel/framework#11724 where users are struggling to work out why their application is failing - this is more problematic when writing a Nix package for a Laravel app because we're necessarily patching and doing strange things that will cause these sorts of failures until the package is correct.
