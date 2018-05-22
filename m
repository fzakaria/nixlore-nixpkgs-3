From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.asyncssh: init at 1.13.0
Date: Tue, 22 May 2018 10:19:54 +0000
Message-ID: <40527.rc189849421@nixpkgs.nixlore.dev>
In-Reply-To: <40527.patch.a58706374cad@nixpkgs.nixlore.dev>
References: <40527@nixpkgs.nixlore.dev> <40527.patch.a58706374cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40527#discussion_r189849421
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    gssapi
> +    libnacl
> +    libsodium
> +    nettle
> +    pyopenssl
> +  ];
> +
> +  patches = [ ./ASYNCSSH-1.12.2_sspi-stub.patch ];

I'd prefer deleting the file using `rm` in `postPatch`. And please add a comment why it is deleted.
