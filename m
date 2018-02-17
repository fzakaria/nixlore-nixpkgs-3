From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.taskwhisperer: init at v11
Date: Sat, 17 Feb 2018 07:56:51 +0000
Message-ID: <35066.rc168915824@nixpkgs.nixlore.dev>
In-Reply-To: <35066.patch.05d9196f7b23@nixpkgs.nixlore.dev>
References: <35066@nixpkgs.nixlore.dev> <35066.patch.05d9196f7b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35066#discussion_r168915824
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix b/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cinatic";
> +    repo = "taskwhisperer";
> +    rev = "v${version}";
> +    sha256 = "1g1301rwnfg5jci78bjpmgxrn78ra80m1zp2inhfsm8jssr1i426";
> +  };
> +
> +  propagatedBuildInputs = [ taskwarrior ];

Do you need to propagate it? It will not add your environment, it means it will be added as a `buildInput` to packages depending on this. Just the `sed` replacement will be enough to keep it in nix store, though.
