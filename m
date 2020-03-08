From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brutespray: init at 1.6.6
Date: Sun, 08 Mar 2020 09:14:38 +0000
Message-ID: <81967.rc389350568@nixpkgs.nixlore.dev>
In-Reply-To: <81967.patch.e0a5d3466403@nixpkgs.nixlore.dev>
References: <81967@nixpkgs.nixlore.dev> <81967.patch.e0a5d3466403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81967#discussion_r389350568
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/brutespray/default.nix b/pkgs/tools/security/brutespray/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [ python3.pkgs.wrapPython makeWrapper ];
> +  buildInputs = [ python3 ];
> +
> +  installPhase = ''
> +    install -Dm0755 brutespray.py $out/bin/brutespray
> +    patchShebangs $out/bin
> +    patchPythonScript $out/bin/brutespray
> +    wrapProgram $out/bin/brutespray \

Is this wrapped eventually twice? If so, we'd like to avoid that.
