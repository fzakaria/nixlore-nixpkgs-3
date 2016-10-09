From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: add darwin support
Date: Sun, 09 Oct 2016 22:35:39 +0000
Message-ID: <19402.rc82533482@nixpkgs.nixlore.dev>
In-Reply-To: <19402.patch.224a6b85fa0e@nixpkgs.nixlore.dev>
References: <19402@nixpkgs.nixlore.dev> <19402.patch.224a6b85fa0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19402#discussion_r82533482
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
> @@ -110,5 +129,10 @@ in stdenv.mkDerivation rec {
>    postFixup = ''
>      chmod +x "$out/opt/vagrant/embedded/gems/gems/bundler-1.12.5/lib/bundler/templates/Executable"
>      chmod +x "$out/opt/vagrant/embedded/gems/gems/vagrant-$version/plugins/provisioners/salt/bootstrap-salt.sh"
> -  '';
> +  '' +
> +  (stdenv.lib.optionalString stdenv.isDarwin ''

Why is this needed? Can't we keep this in the same place as other platforms?
