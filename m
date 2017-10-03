From: "stumoss" <stumoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-plugin-vrapper: init at 0.72.0
Date: Tue, 03 Oct 2017 08:15:58 +0000
Message-ID: <29948.rc142337287@nixpkgs.nixlore.dev>
In-Reply-To: <29948.rc142003687@nixpkgs.nixlore.dev>
References: <29948@nixpkgs.nixlore.dev> <29948.rc142003687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29948#discussion_r142337287
X-GitHub-Login: stumoss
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

@vyp I'm not an expert on eclipse plugins (I just had an itch for vim compatible keybindings) but as far as I understand an update site is just the "Eclipse way" of packaging plugins. Essentially you generate a directory structure and xml file that describes the structure. This can then be pointed to from within eclipse's "Install New Software" menu. Eclipse will know how to install the software assuming you have packaged it correctly.

I believe [this link](https://help.eclipse.org/neon/index.jsp?topic=%2Forg.eclipse.pde.doc.user%2Fconcepts%2Fupdate_site.htm) might help describe it better than I can.
