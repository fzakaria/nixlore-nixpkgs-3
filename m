From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sun, 15 Jan 2017 14:26:02 +0000
Message-ID: <21822.rc96139009@nixpkgs.nixlore.dev>
In-Reply-To: <21822.patch.bbd1c3d58a86@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev> <21822.patch.bbd1c3d58a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#discussion_r96139009
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/HEAD.nix b/pkgs/applications/science/logic/coq/HEAD.nix
> @@ -1,26 +1,29 @@
> [...]
> -  buildIde = lablgtk != null;
> -  ideFlags = if buildIde then "-lablgtkdir ${lablgtk}/lib/ocaml/*/site-lib/lablgtk2 -coqide opt" else "";
> +  ideFlags = if buildIde then "-lablgtkdir ${ocamlPackages_4_02.lablgtk}/lib/ocaml/*/site-lib/lablgtk2 -coqide opt" else "";
>    csdpPatch = if csdp != null then ''
>      substituteInPlace plugins/micromega/sos.ml --replace "; csdp" "; ${csdp}/bin/csdp"
>      substituteInPlace plugins/micromega/coq_micromega.ml --replace "System.is_in_system_path \"csdp\"" "true"
>    '' else "";
> +  ocaml = ocamlPackages_4_02.ocaml;

@vbgl I overrode the definition here so that there is no need to put an extra prefix `ocamlPackages_4_02` in `buildInputs`. Plus, the version-specific statement is localized to only within the let clause. WDYT?
