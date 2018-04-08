From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmlcopyeditor: init at 1.2.1.3
Date: Sun, 08 Apr 2018 22:53:27 +0000
Message-ID: <38545.rc179964667@nixpkgs.nixlore.dev>
In-Reply-To: <38545.patch.fa69f5582369@nixpkgs.nixlore.dev>
References: <38545@nixpkgs.nixlore.dev> <38545.patch.fa69f5582369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38545#discussion_r179964667
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/xmlcopyeditor/default.nix b/pkgs/applications/editors/xmlcopyeditor/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "xmlcopyeditor-${version}";
> +  version = "1.2.1.3";
> +
> +  src = fetchurl {
> +    name = "${name}.tar.gz";
> +    url = "https://sourceforge.net/projects/xml-copy-editor/files/xmlcopyeditor-linux/${version}/${name}.tar.gz/download";

Use the mirror url instead: `mirror://sourceforge/project/xml-copy-editor/xmlcopyeditor-linux/${version}/${name}.tar.gz`. Then the name will also be set to the last part automatically, so you can remove your name attribute.
