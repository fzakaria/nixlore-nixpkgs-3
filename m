From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 18:24:00 +0000
Message-ID: <43470.rc202435235@nixpkgs.nixlore.dev>
In-Reply-To: <43470.rc202301309@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.rc202301309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202435235
X-GitHub-Login: matthewbauer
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

Yeah it’s pretty much unavoidable. You could use wrapProgram though (it will generate a file that looks pretty close to this anyway).
