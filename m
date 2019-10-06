From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quast: init at 5.0.2
Date: Sun, 06 Oct 2019 20:40:05 +0000
Message-ID: <70401.rc331809243@nixpkgs.nixlore.dev>
In-Reply-To: <70401.patch.eb51b462aa02@nixpkgs.nixlore.dev>
References: <70401@nixpkgs.nixlore.dev> <70401.patch.eb51b462aa02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70401#discussion_r331809243
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/quast/default.nix b/pkgs/applications/science/biology/quast/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +       old_rpath=$(patchelf --print-rpath $file) && \
> +       patchelf --set-rpath $old_rpath:${stdenv.cc.cc.lib}/lib $file || true
> +   done
> +  '';
> +
> +  dontPatchELF = true;
> +
> +  doCheck = false;

Please leave a comment of explanation.
