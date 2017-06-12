From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifelines: init at unstable-2019-05-07
Date: Mon, 12 Jun 2017 22:02:27 +0000
Message-ID: <26537.rc121538226@nixpkgs.nixlore.dev>
In-Reply-To: <26537.patch.8f60b7c905c2@nixpkgs.nixlore.dev>
References: <26537@nixpkgs.nixlore.dev> <26537.patch.8f60b7c905c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26537#discussion_r121538226
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lifelines/default.nix b/pkgs/applications/misc/lifelines/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    automake -a
> +  '';
> +
> +  meta = {
> +    description = "Genealogy tool with ncurses interface";
> +    homepage = "https://github.com/MarcNo/lifelines";
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = [ stdenv.lib.maintainers.disassembler ];

Note that  leaving `platforms` unspecified means the package only builds for `x86_64-linux` (before, it'd end up not being built at all ...).
