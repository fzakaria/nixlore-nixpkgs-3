From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: 3.0.14 -> 3.3.9 & fix build
Date: Sun, 01 Mar 2020 18:39:40 +0000
Message-ID: <81443.rc386130360@nixpkgs.nixlore.dev>
In-Reply-To: <81443.rc386124053@nixpkgs.nixlore.dev>
References: <81443@nixpkgs.nixlore.dev> <81443.rc386124053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81443#discussion_r386130360
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/iterm2/default.nix b/pkgs/applications/misc/iterm2/default.nix
> @@ -1,31 +1,48 @@
> [...]
>    installPhase = ''
> -    mkdir -p "$out/Applications"
> -    mv "build/Deployment/iTerm2.app" "$out/Applications/iTerm.app"
> +    mkdir -p $out/Applications
> +    mv Build/Products/Deployment/iTerm2.app $out/Applications/iTerm.app
> +  '';
> +
> +  sandboxProfile = ''

The `sandboxProfile` allows to make an impure derivation a bit _purer_ by specifying some access (read, write) rules. As mentioned it was copied from the `macvim`derivation and they state that it does the following:
> We rely on the user's Xcode install to build. It may be located in an arbitrary place, and
  it's not clear what system-level components it may require, so for now we'll just allow full
  filesystem access. This way the package still can't access the network.
