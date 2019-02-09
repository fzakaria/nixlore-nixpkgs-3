From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Sat, 09 Feb 2019 21:17:57 +0000
Message-ID: <44047.rc255313976@nixpkgs.nixlore.dev>
In-Reply-To: <44047.patch.475c7c591780@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev> <44047.patch.475c7c591780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#discussion_r255313976
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.11/qtbase-additional.patch b/pkgs/development/libraries/qt-5/5.11/qtbase-additional.patch
> @@ -0,0 +1,32 @@
> [...]
> +         QStringList *app_libpaths = new QStringList;
> +         coreappdata()->app_libpaths.reset(app_libpaths);
> + 
> ++		{
> ++			// Start at the binary; this allows us to *always* start by stripping the last part.
> ++			QStringList components = applicationFilePath().split(QDir::separator());
> ++
> ++			// We don't care about /nix/store/nix-support, only /nix/store/*/nix-support

I am uncomfortable with searching upward from the executable in this way. Going up one level should be fine (from `/nix/store/.../bin/foo` to `/nix/store/.../nix-support/`). The part about `components.length() > 3` smells fishy to me; what happens if Nix is built with a different store path, such as a user-mode installation?
