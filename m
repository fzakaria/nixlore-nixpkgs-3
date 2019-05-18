From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] ephemeral: init at 5.1.0
Date: Sat, 18 May 2019 16:35:15 +0000
Message-ID: <61665.rc285348236@nixpkgs.nixlore.dev>
In-Reply-To: <61665.patch.a2cb41c23833@nixpkgs.nixlore.dev>
References: <61665@nixpkgs.nixlore.dev> <61665.patch.a2cb41c23833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61665#discussion_r285348236
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ephemeral/default.nix b/pkgs/applications/networking/browsers/ephemeral/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    sha256 = "1wfrbbdw429q2mkycn87fhci0jidcsflk5f2lbzfzccbcs8msffz";
> +  };
> +
> +  nativeBuildInputs = [
> +    desktop-file-utils
> +    gettext
> +    hicolor-icon-theme
> +    libgee

the final executable links against libgee so I imagine it is a buildInput rather than a nativeBuildInput.
