From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Pantheon use mutter334
Date: Mon, 06 Apr 2020 04:19:12 +0000
Message-ID: <73906.rc403821816@nixpkgs.nixlore.dev>
In-Reply-To: <73906.patch.b0f0003c6e2d@nixpkgs.nixlore.dev>
References: <73906@nixpkgs.nixlore.dev> <73906.patch.b0f0003c6e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73906#discussion_r403821816
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/services/elementary-notifications/default.nix b/pkgs/desktops/pantheon/services/elementary-notifications/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  postPatch = ''
> +    chmod +x meson/post_install.py
> +    patchShebangs meson/post_install.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Gtk notification server for Pantheon";

```suggestion
    description = "GTK notification server for Pantheon";
```
