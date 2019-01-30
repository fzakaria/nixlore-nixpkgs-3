From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] betterlockscreen: init at 3.0.1
Date: Wed, 30 Jan 2019 22:07:09 +0000
Message-ID: <54966.rc252457746@nixpkgs.nixlore.dev>
In-Reply-To: <54966.patch.16a360099da9@nixpkgs.nixlore.dev>
References: <54966@nixpkgs.nixlore.dev> <54966.patch.16a360099da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54966#discussion_r252457746
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/betterlockscreen/default.nix b/pkgs/misc/screensavers/betterlockscreen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  patches = [ (substituteAll {
> +    src = ./replace-i3lock.patch;
> +  })];
> +
> +  # unpack fetches and unpatcks
> +  # patch patches for i3lock to i3lock-color
> +  # install wraps the program, with all the dependencies
> +  phases = ["unpackPhase" "patchPhase" "postInstall"];

it is not good to override phases, you should be able to  just drop this line.
