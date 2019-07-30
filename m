From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: init at 4.2.10.23938
Date: Tue, 30 Jul 2019 19:52:02 +0000
Message-ID: <62708.rc308912516@nixpkgs.nixlore.dev>
In-Reply-To: <62708.rc308092778@nixpkgs.nixlore.dev>
References: <62708@nixpkgs.nixlore.dev> <62708.rc308092778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62708#discussion_r308912516
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  '';
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  buildInputs = [
> +    stdenv.cc.cc.lib
> +    gnome2.gtk

I get 
`$ nix-build -A bcompare
error: undefined variable 'gtk2' at /home/ktor/development/projects/nixpkgs/pkgs/applications/version-management/bcompare/default.nix:39:5`
when I change that.
