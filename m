From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.4.0 -> 0.5.0
Date: Fri, 17 Aug 2018 14:36:48 +0000
Message-ID: <45267.rc210930099@nixpkgs.nixlore.dev>
In-Reply-To: <45267.rc210925672@nixpkgs.nixlore.dev>
References: <45267@nixpkgs.nixlore.dev> <45267.rc210925672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45267#discussion_r210930099
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-review/default.nix b/pkgs/tools/package-management/nix-review/default.nix
> @@ -3,27 +3,23 @@
> [...]
> -
> -  preFixup = ''
> -    wrapProgram $out/bin/nix-review --prefix PATH : ${stdenv.lib.makeBinPath [
> -      git nix
> -    ]}
> -  '';
> +  makeWrapperArgs = [
> +    "--prefix" "PATH" ":" "${lib.makeBinPath [ nix git ]}"

It is a setuptools project, there is no way to detect from there. Also it would be wrong to capture the PATH at build time with respect to cross compilation. A hack would be to add it to `propagatedBuildInputs` which works because of the way buildPythonPackage works. But this is also incorrect because it is a runtime dependency not a build time dependency.
