From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] get nix-writers into nixpkgs
Date: Sun, 18 Nov 2018 22:53:43 +0000
Message-ID: <49290.rc234466451@nixpkgs.nixlore.dev>
In-Reply-To: <49290@nixpkgs.nixlore.dev>
References: <49290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49290#discussion_r234466451
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers.nix b/pkgs/build-support/writers.nix
> @@ -0,0 +1,213 @@
> [...]
> +  #
> +  # Examples:
> +  #   writebash = makeScriptWriter { interpreter = "${pkgs.bash}/bin/bash"; }
> +  #   makeScriptWriter { interpreter = "${pkgs.dash}/bin/dash"; } "hello" "echo hello world"
> +  makeScriptWriter = { interpreter, check ? null }: name: text:
> +    assert (with types; either absolute-pathname filename).check name;
> +    pkgs.write (baseNameOf name) {
> +      ${optionalString (types.absolute-pathname.check name) name} = {

Is the syntax here correct?
