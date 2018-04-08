From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmlcopyeditor: init at 1.2.1.3
Date: Sun, 08 Apr 2018 22:43:04 +0000
Message-ID: <38545.rc179964388@nixpkgs.nixlore.dev>
In-Reply-To: <38545.patch.fa69f5582369@nixpkgs.nixlore.dev>
References: <38545@nixpkgs.nixlore.dev> <38545.patch.fa69f5582369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38545#discussion_r179964388
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/xmlcopyeditor/default.nix b/pkgs/applications/editors/xmlcopyeditor/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    name = "${name}.tar.gz";
> +    url = "https://sourceforge.net/projects/xml-copy-editor/files/xmlcopyeditor-linux/${version}/${name}.tar.gz/download";
> +    sha256 = "0bwxn89600jbrkvlwyawgc0c0qqxpl453mbgcb9qbbxl8984ns4v";
> +  };
> +
> +  buildInputs = [ aspell boost expat expect intltool libxml libxslt pcre xercesc wxwidgets ];
> +
> +  C_INCLUDE_PATH = "${pkgs.libxml2.dev}/include/libxml2";

This attribute doesn't seem to be used so it should be removed.
