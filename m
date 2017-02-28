From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: 2.3.1 -> 2.3.2 + fixed scmp_sys_resolver
Date: Tue, 28 Feb 2017 23:04:04 +0000
Message-ID: <23303.rc103573811@nixpkgs.nixlore.dev>
In-Reply-To: <23303.patch.98edb2436861@nixpkgs.nixlore.dev>
References: <23303@nixpkgs.nixlore.dev> <23303.patch.98edb2436861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23303#discussion_r103573811
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libseccomp/default.nix b/pkgs/development/libraries/libseccomp/default.nix
> @@ -1,26 +1,30 @@
> [...]
> +  buildInputs = [ getopt makeWrapper ];
>  
>    patchPhase = ''
>      patchShebangs .
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/scmp_sys_resolver --prefix LD_LIBRARY_PATH ":" $out/lib

That postInstall action can be reported on the previous version of the package on stable channels (16.09 and 17.03) in order to make the `scmp_sys_resolver` command work. It also needs the makeWrapper build input.
