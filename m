From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.irmin: init at 1.4.0
Date: Mon, 02 Dec 2019 08:45:06 +0000
Message-ID: <74818.rc352472085@nixpkgs.nixlore.dev>
In-Reply-To: <74818.patch.c5298c943eb3@nixpkgs.nixlore.dev>
References: <74818@nixpkgs.nixlore.dev> <74818.patch.c5298c943eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74818#discussion_r352472085
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/irmin/default.nix b/pkgs/development/ocaml-modules/irmin/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mirage";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0f272h9d0hs0wn5m30348wx7vz7524yk40wx5lx895vv3r3p7q7c";
> +  };
> +
> +  buildInputs = [ astring cstruct fmt hex jsonm logs ocaml_lwt ocamlgraph uri ];

```suggestion
  propagatedBuildInputs = [ astring cstruct fmt hex jsonm logs ocaml_lwt ocamlgraph uri ];
```
