From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Tue, 18 Feb 2020 14:56:39 +0000
Message-ID: <80037.rc380723635@nixpkgs.nixlore.dev>
In-Reply-To: <80037.rc379332976@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.rc379332976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r380723635
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/snipe-it/01-snipeit-public-upload-env.patch b/pkgs/servers/web-apps/snipe-it/01-snipeit-public-upload-env.patch
> @@ -0,0 +1,468 @@
> [...]
> + 
> +         \App::singleton('consumables_upload_url', function(){
> +@@ -132,7 +132,7 @@ class SettingsServiceProvider extends ServiceProvider
> + 
> +         // Components paths and URLs
> +         \App::singleton('components_upload_path', function(){
> +-            return public_path('/uploads/components/');
> ++            return getenv('SNIPEIT_PUBLIC_UPLOADS_DIR') . '/components/';

I can't patch `public_path` because it's only the `uploads` subdirectory of the public path that needs to be changed.
