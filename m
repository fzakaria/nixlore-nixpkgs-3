From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pick-colour-picker: init at unstable-2019-10-11
Date: Fri, 13 Dec 2019 22:49:45 +0000
Message-ID: <74562.rc357862386@nixpkgs.nixlore.dev>
In-Reply-To: <74562@nixpkgs.nixlore.dev>
References: <74562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74562#discussion_r357862386
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pick-colour-picker/default.nix b/pkgs/development/python-modules/pick-colour-picker/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    glib
> +    pygobject3
> +    pycairo
> +    gtk3
> +    gobject-introspection

not sure about propagating some of these, means that you may introduce binaries to the PATH which are not meant to be there.
