From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Mon, 25 Mar 2019 21:48:27 +0000
Message-ID: <58173.rc268866311@nixpkgs.nixlore.dev>
In-Reply-To: <58173.rc268861816@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.rc268861816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r268866311
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/brillo/default.nix b/pkgs/os-specific/linux/brillo/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name = "brillo-${version}";
> +  src = fetchFromGitLab {
> +    owner= "cameronnemo";
> +    repo= "brillo";
> +    rev= "v${version}";
> +    sha256 = "1syv3iav7bwr84x9frz1qd6qmgp8ldbjs4gl3r94nhllkai9spaq";
> +  };
> +  makeFlags = [ "PREFIX=" "DESTDIR=$(out)"];

The AppArmor directory is set to `$(DESTDIR)/etc/apparmor.d` though so surely I can't change this without either patching or setting `DESTDIR` (I could just be misunderstanding makefiles though)
