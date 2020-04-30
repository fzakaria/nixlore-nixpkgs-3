From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacspeak: init at 51.0
Date: Thu, 30 Apr 2020 16:09:13 +0000
Message-ID: <73957.rc418124475@nixpkgs.nixlore.dev>
In-Reply-To: <73957.patch.675a89fadea8@nixpkgs.nixlore.dev>
References: <73957@nixpkgs.nixlore.dev> <73957.patch.675a89fadea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73957#discussion_r418124475
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/emacspeak/default.nix b/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = version;
> +    sha256 = "06azq2566pj4pnyawqm9387ybp3wr1pr6828hhdxhki4dpn9pj8g";
> +  };
> +
> +  nativeBuildInputs = [ rsync gnused ];
> +  buildInputs = [ emacs tcl tclx espeak-ng ];
> +  postPatch = ''
> +    substituteInPlace servers/native-espeak/Makefile --replace '/usr/include/tcl$(TCL_VERSION)' ${tcl}/include

You can overwrite both setting:

```
makeFlags = [ "TCL_INCLUDE=${tcl}/include" "LIBPARENTDIR = /" ];
```
