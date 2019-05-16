From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crosvm: init at 77.0.3865.105
Date: Thu, 16 May 2019 02:03:34 +0000
Message-ID: <52352.rc284515264@nixpkgs.nixlore.dev>
In-Reply-To: <52352.rc284423071@nixpkgs.nixlore.dev>
References: <52352@nixpkgs.nixlore.dev> <52352.rc284423071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52352#discussion_r284515264
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      mkdir -p $out/share/policy/
> +      cp seccomp/${arch}/* $out/share/policy/
> +      wrapProgram $out/bin/crosvm --set CROSVM_SECCOMP_POLICY_DIR $out/share/policy/
> +    '';
> +
> +    meta = with stdenv.lib; {
> +      description = "A secure virtual machine monitor for KVM";
> +      homepage = https://chromium.googlesource.com/chromiumos/platform/crosvm/;

Thanks, fixed.
