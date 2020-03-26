From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Thu, 26 Mar 2020 19:26:13 +0000
Message-ID: <83336.rc398835149@nixpkgs.nixlore.dev>
In-Reply-To: <83336.patch.677618682a1a@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev> <83336.patch.677618682a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#discussion_r398835149
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/glib-2.0/schemas
> +    cp -r $src/share/* $out/share/
> +    glib-compile-schemas $out/share/glib-2.0/schemas
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Privacy-first fitness tracking. Your health, your data, your machine.";

```suggestion
    description = "Privacy-first fitness tracking. Your health, your data, your machine";
```

the docs on meta attributes in nixpkgs say no ending period in `description`
