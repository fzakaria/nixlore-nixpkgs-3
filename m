From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Fri, 16 Nov 2018 08:48:21 +0000
Message-ID: <41261.rc234127548@nixpkgs.nixlore.dev>
In-Reply-To: <41261.rc234126963@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.rc234126963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r234127548
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mininet.nix b/nixos/modules/programs/mininet.nix
> @@ -0,0 +1,40 @@
> [...]
> +  mnexecWrapped = pkgs.runCommand "mnexec-wrapper"
> +    { buildInputs = [ pkgs.makeWrapper pkgs.pythonPackages.wrapPython ]; }
> +    ''
> +      makeWrapper ${pkgs.mininet}/bin/mnexec \
> +        $out/bin/mnexec \
> +        --prefix PATH : "${generatedPath}"
> +
> +      makeWrapper ${pyEnv}/bin/mn $out/bin/mn

ok. maybe `ln -s ${pyEnv}/bin/mn $out/bin/mn` is still required if the environment also contains other binaries.
