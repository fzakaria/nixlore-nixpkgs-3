From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Sun, 22 Mar 2020 16:06:50 +0000
Message-ID: <81079.rc396110448@nixpkgs.nixlore.dev>
In-Reply-To: <81079.patch.87c5830367c6@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.patch.87c5830367c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r396110448
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/text-translator/fix-deps.patch b/pkgs/desktops/gnome-3/extensions/text-translator/fix-deps.patch
> @@ -0,0 +1,45 @@
> [...]
> +index 421a2aa..6b84ef9 100644
> +--- a/extension.js
> ++++ b/extension.js
> +@@ -6,6 +6,7 @@
> +             GIRepository.Repository.prepend_search_path("/usr/lib/" + path);
> +         }
> +     );
> ++    GIRepository.Repository.prepend_search_path('@clutter@');

As mentioned in the comments, `extension.js` does not need path to clutter, it will get it from GNOME Shell/Mutter.
