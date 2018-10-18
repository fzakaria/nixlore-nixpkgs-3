From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 22:17:22 +0000
Message-ID: <48637.rc226483551@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226483551
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/switchboard/plugs-path-env.patch b/pkgs/desktops/elementary/switchboard/plugs-path-env.patch
> @@ -0,0 +1,77 @@
> [...]
> ++        }
> ++
> ++        var base_folder = File.new_for_path (plugs_path);
> +         find_plugins (base_folder);
> +     }
> +
> +@@ -68,7 +76,7 @@ public class Switchboard.PlugsManager : GLib.Object {
> +         module.make_resident ();

Could you drop the whitespace change hunks? Possibly clean it up upstream.
