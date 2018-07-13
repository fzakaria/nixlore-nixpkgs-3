From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 09:52:30 +0000
Message-ID: <43470.rc202301309@nixpkgs.nixlore.dev>
In-Reply-To: <43470.patch.4ada74e29321@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.patch.4ada74e29321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202301309
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/dwarf-therapist.in b/pkgs/games/dwarf-fortress/dwarf-therapist/dwarf-therapist.in
> @@ -0,0 +1,26 @@
> [...]
> +    ln -s "$install_dir/share/dwarftherapist/$path" "$DT_DIR/$path"
> +  fi
> +}
> +
> +cd "$install_dir/share/dwarftherapist"
> +update_path memory_layouts
> +
> +QT_QPA_PLATFORM_PLUGIN_PATH="@qt_plugin_path@" \

Is there a better way to fix this? Seems to be the same as #37864.
