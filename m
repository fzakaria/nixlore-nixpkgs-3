From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Sat, 14 Dec 2019 11:28:18 +0000
Message-ID: <75561.rc357912484@nixpkgs.nixlore.dev>
In-Reply-To: <75561.rc357715465@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev> <75561.rc357715465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#discussion_r357912484
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/unstick/default.nix b/pkgs/os-specific/linux/unstick/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  sourceRoot = "source/src";
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +  buildInputs = [ libseccomp ];
> +
> +  meta = {
> +    homepage = https://github.com/kwohlfahrt/unstick.git;

The `.git` is definitely out of place, fixed.

The majority of URLs on the `homepage` attribute across nixpkgs are unquoted (10k unquoted, 2k quoted according to `git grep`), is there any style guide for things like this?
