From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dRonin: init at 2018-06-30. breakpad: init at 2018-07-06
Date: Thu, 19 Jul 2018 22:16:42 +0000
Message-ID: <43572.rc203889676@nixpkgs.nixlore.dev>
In-Reply-To: <43572.patch.a7f5b2ac7890@nixpkgs.nixlore.dev>
References: <43572@nixpkgs.nixlore.dev> <43572.patch.a7f5b2ac7890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43572#discussion_r203889676
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/breakpad/default.nix b/pkgs/development/libraries/breakpad/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  prePatch = ''
> +    cp -r $breakpad_lss src/third_party/lss
> +    chmod +w -R src/third_party/lss
> +  '';
> +
> +  meta = {

The rest of `meta` should be filled out.
