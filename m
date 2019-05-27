From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throttled: fix for Intel CPU throttling issues
Date: Mon, 27 May 2019 12:53:34 +0000
Message-ID: <62101.rc287779648@nixpkgs.nixlore.dev>
In-Reply-To: <62101.patch.cf8457d3cc61@nixpkgs.nixlore.dev>
References: <62101@nixpkgs.nixlore.dev> <62101.patch.cf8457d3cc61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62101#discussion_r287779648
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/throttled/default.nix b/pkgs/tools/system/throttled/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    dbus-python
> +    pygobject3
> +  ];
> +
> +  # The upstream unit both assumes the install location, and tries to run in a virtualenv 
> +  patchPhase = ''sed -e 's|ExecStart=.*|ExecStart=${placeholder "out"}/bin/lenovo_fix.py|' -i systemd/lenovo_fix.service'';
> +
> +  installPhase = ''

Add `runHook preInstall` at the beginning of the phase, and `runHook postInstall` at the end
