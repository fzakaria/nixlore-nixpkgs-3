From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcolor3: init at 2.2
Date: Wed, 04 Oct 2017 07:53:44 +0000
Message-ID: <30069.rc142602114@nixpkgs.nixlore.dev>
In-Reply-To: <30069.patch.ed0146b237dd@nixpkgs.nixlore.dev>
References: <30069@nixpkgs.nixlore.dev> <30069.patch.ed0146b237dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30069#discussion_r142602114
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gcolor3/default.nix b/pkgs/applications/graphics/gcolor3/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  configureScript = "./autogen.sh";
> +
> +  meta = {
> +    description = "A simple color chooser written in GTK3";
> +    homepage = https://hjdskes.github.io/projects/gcolor3/;
> +    license = stdenv.lib.licenses.gpl2;
> +    maintainers = with stdenv.lib.maintainers; [ jtojnar ];
> +    platforms = stdenv.lib.platforms.unix;

It does not build on macOS: https://travis-ci.org/NixOS/nixpkgs/jobs/282964506
You can limit the platforms to Linux.
