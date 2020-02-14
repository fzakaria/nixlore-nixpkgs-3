From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Fri, 14 Feb 2020 10:34:41 +0000
Message-ID: <80037.rc379359796@nixpkgs.nixlore.dev>
In-Reply-To: <80037.patch.8fae48d1d494@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.patch.8fae48d1d494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r379359796
X-GitHub-Login: Ma27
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

Why is this an improvement over the framework's exception handler? And I'm not sure if we want to leak call traces and stuff like this in a production environment.
