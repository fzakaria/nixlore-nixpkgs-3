From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacspeak: init at 51.0
Date: Thu, 30 Apr 2020 16:14:12 +0000
Message-ID: <73957.rc418127775@nixpkgs.nixlore.dev>
In-Reply-To: <73957.patch.675a89fadea8@nixpkgs.nixlore.dev>
References: <73957@nixpkgs.nixlore.dev> <73957.patch.675a89fadea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73957#discussion_r418127775
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/emacspeak/default.nix b/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "tvraman";
> +    repo = "emacspeak";
> +    rev = version;
> +    sha256 = "06azq2566pj4pnyawqm9387ybp3wr1pr6828hhdxhki4dpn9pj8g";
> +  };
> +
> +  nativeBuildInputs = [ rsync gnused ];
> +  buildInputs = [ emacs tcl tclx espeak-ng ];

If emacs is used during the build for byte-compiling, it should be in `nativeBuildInputs`.
