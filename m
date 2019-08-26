From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glib: add getSchemaPath, makeSchemaPath
Date: Mon, 26 Aug 2019 23:35:42 +0000
Message-ID: <67488.rc317840052@nixpkgs.nixlore.dev>
In-Reply-To: <67488.patch.ed2aa6313f6d@nixpkgs.nixlore.dev>
References: <67488@nixpkgs.nixlore.dev> <67488.patch.ed2aa6313f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67488#discussion_r317840052
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -176,6 +176,8 @@ stdenv.mkDerivation rec {
>  
>    passthru = {
>      gioModuleDir = "lib/gio/modules";
> +    makeSchemaPath = dir: name: "${dir}/share/gsettings-schemas/${name}/glib-2.0/schemas";
> +    getSchemaPath = pkg: glib.makeSchemaPath pkg pkg.name;

Maybe getting if from `rec` attrset would be nicer – locality and stuff.
