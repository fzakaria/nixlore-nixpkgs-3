From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Tue, 11 Jun 2019 12:11:16 +0000
Message-ID: <62733.rc292421253@nixpkgs.nixlore.dev>
In-Reply-To: <62733.rc291359936@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.rc291359936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r292421253
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ktikz/default.nix b/pkgs/applications/graphics/ktikz/default.nix
> @@ -1,70 +1,58 @@
> [...]
>    meta = with stdenv.lib; {
>      description = "Editor for the TikZ language";
> +    homepage = "https://github.com/fhackenberger/ktikz";
>      license = licenses.gpl2;
>      platforms = platforms.linux;
>      maintainers = [ maintainers.layus ];
> +    longDescription = ''
> +      You will also need a working *tex installation in your PATH, containing at least `preview` and `pgf`.

This remark makes total sense. My concern is that providing a minimal environment will make qtikz break later on, in unexpected ways. I think it is better to provide none, so that users get a proper error on the first use, and know that they have to provide a working TeX environment.

Providing a default environment would help, but then users will start wondering how to add packages to it. They may also have issues to know if they are using their own environment instead of the default one, etc.

But it kind of boils down to personal tastes. My use of qtikz (and from the time it has been broken, it seems I am the only user) is to generate figures that will be included in larger, complete documents. These figures use packages from that document, and extra tikz libraries from my tex install. A default tex installation is nearly useless for me and would, as stated above, be more confusing that helpful.

This question has a broader scope than this lone package. I guess it arises in other applications. I should maybe start a ML thread...
