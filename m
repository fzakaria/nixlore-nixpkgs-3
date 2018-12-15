From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Sat, 15 Dec 2018 23:04:31 +0000
Message-ID: <51796.rc241963177@nixpkgs.nixlore.dev>
In-Reply-To: <51796.rc240823865@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.rc240823865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r241963177
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dsview/default.nix b/pkgs/applications/science/electronics/dsview/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    owner = "DreamSourceLab";
> +    repo = "DSView";
> +    rev = version;
> +    sha256 = "189i3baqgn8k3aypalayss0g489xi0an9hmvyggvxmgg1cvcwka2";
> +};
> +
> +# DSView has special versions of libsigrok and libsigrokdecode that we use here.
> +# They are vendored into the DSView source tree but need to be built differently with different build systems.

The issue I was facing here is how to override the directory where the sources are. In the original `libsigrok` and `libsigrokdecode` they are in the top level of `src`. While in the `libsigrok4dsl` and `libsigrokdecode4dsl` they are in a subdirectory of the `dsview` sources.
