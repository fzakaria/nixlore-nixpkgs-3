From: "stumoss" <stumoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-plugin-vrapper: init at 0.72.0
Date: Sat, 30 Sep 2017 13:03:28 +0000
Message-ID: <29948.rc142005803@nixpkgs.nixlore.dev>
In-Reply-To: <29948.rc142003687@nixpkgs.nixlore.dev>
References: <29948@nixpkgs.nixlore.dev> <29948.rc142003687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29948#discussion_r142005803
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

Mainly this was done as there is no other plugin currently using fetchFromGithub. I'm happy to use it if that's the preferred way.
