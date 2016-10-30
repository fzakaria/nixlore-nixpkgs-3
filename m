From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: use overrideAttrs instead of overrideDerivation
Date: Sun, 30 Oct 2016 18:28:47 +0000
Message-ID: <20001.rc85665806@nixpkgs.nixlore.dev>
In-Reply-To: <20001.patch.3d99eea85208@nixpkgs.nixlore.dev>
References: <20001@nixpkgs.nixlore.dev> <20001.patch.3d99eea85208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20001#discussion_r85665806
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/customizing-packages.xml b/nixos/doc/manual/configuration/customizing-packages.xml
> @@ -42,29 +42,30 @@ construction, so without them,
> [...]
> -  [ (pkgs.lib.overrideDerivation pkgs.emacs (attrs: {
> -      name = "emacs-25.0-pre";
> -      src = /path/to/my/emacs/tree;
> -    }))
> -  ];
> +environment.systemPackages = [
> +  (pkgs.lib.overrideAttrs pkgs.emacs (oldAttrs: {
> +    name = "emacs-25.0-pre";

There is no `lib.overrideAttrs`, only `emacs.overrideAttrs` it seems.
