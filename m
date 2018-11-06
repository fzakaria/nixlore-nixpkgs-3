From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Tue, 06 Nov 2018 09:43:57 +0000
Message-ID: <49684.rc231055234@nixpkgs.nixlore.dev>
In-Reply-To: <49684.rc230836181@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.rc230836181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r231055234
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -0,0 +1,36 @@
> [...]
> +  checkPhase = ''
> +    runHook preCheck
> +    dune runtest -p ${pname}
> +    runHook postCheck
> +  '';
> +  installPhase = ''
> +    runHook preInstall
> +    ${dune.installPhase}

No opposition to this, except that if this is added in the `nativeBuildInputs`, this is something else that won't be overridable (it will be there even if it's not used).
