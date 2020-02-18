From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: use correct p11-kit output
Date: Tue, 18 Feb 2020 17:44:03 +0000
Message-ID: <80453.rc380831835@nixpkgs.nixlore.dev>
In-Reply-To: <80453.patch.02213fdff268@nixpkgs.nixlore.dev>
References: <80453@nixpkgs.nixlore.dev> <80453.patch.02213fdff268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80453#discussion_r380831835
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
> @@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
>      # Hardcode paths used by Flatpak itself.
>      (substituteAll {
>        src = ./fix-paths.patch;
> -      p11 = p11-kit;
> +      p11 = p11-kit.dev;

Could we instead use 

```suggestion
      p11kit = "${p11-kit.dev}/bin/p11-kit";
```

and substitute `@p11kit@` in the patch?
