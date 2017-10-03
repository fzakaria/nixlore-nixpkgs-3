From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-plugin-vrapper: init at 0.72.0
Date: Tue, 03 Oct 2017 08:19:48 +0000
Message-ID: <29948.rc142337979@nixpkgs.nixlore.dev>
In-Reply-To: <29948.rc142003687@nixpkgs.nixlore.dev>
References: <29948@nixpkgs.nixlore.dev> <29948.rc142003687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29948#discussion_r142337979
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -447,6 +447,27 @@ rec {
> [...]
> +  vrapper = buildEclipseUpdateSite rec {
> +    name = "vrapper-${version}";
> +    version = "0.72.0";
> +    owner = "vrapper";
> +    repo = "vrapper";
> +    date = "20170311";
> +
> +    src = fetchzip {

@vyp Eclipse has this concept of an "update site" that it uses to download plugins (and check for updates). This is just a static web site having a special directory structure holding one or more plugins (in Java JAR files) and some meta files. For vrapper the update site seems to be here: http://vrapper.sourceforge.net/update-site/stable/ and the root file is typically called [site.xml](http://vrapper.sourceforge.net/update-site/stable/site.xml). To install plugins through Eclipse you can add the update site URL and Eclipse will let you install any plugins found there.

Fortunately for us, many plugin authors also provide the update site as a downloadable ZIP file and the support code in [plugins.nix](https://github.com/NixOS/nixpkgs/blob/5562181d325cfe5eb2fcd4eca49f028f2991171a/pkgs/applications/editors/eclipse/plugins.nix#L45-L82) knows about the directory structure and can install plugins from this downloaded update site.

As a consequence we have that the Eclipse plugins in NixOS are all installed as prebuilt JARs. None of them are built from source and therefore one typically wouldn't set the derivation `src` to download the plugin source code (like using `fetchFromGitHub`).
