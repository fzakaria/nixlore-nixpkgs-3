From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Sat, 04 Nov 2017 09:28:52 +0000
Message-ID: <31182.c341883588@nixpkgs.nixlore.dev>
In-Reply-To: <31182@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#issuecomment-341883588
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I can implement a blacklist (probably `*envp[]` filtered with `strncmp`, don't know a better approach, also don't know which environment variables should be in that list) and bind-mounting every dir in `/` (if `/host/host` exists, it probably should take precedence?).

I'd prefer this PR to be mostly a feature parity rewrite, once done I'll open a new one :-)

> On /etc/ld-nix.so.cache -- this won't actually help because one still needs LD_LIBRARY_PATH for things like /run/opengl-driver. I tried to add NIX_LD_LIBRARY_PATH some time ago but ld.so's codebase is awful and I lost my motivation along the way. I have even mentioned problems with LD_LIBRARY_PATH during NixCon but not sure how to tackle that yet.

I see... I'll look into the linker. This fragment of `emultempl/elf32.em` looks promising:
```
if [ "x${NATIVE}" = xyes ] ; then
fragment <<EOF
	  if (command_line.rpath_link == NULL
	      && command_line.rpath == NULL)
	    {
	      lib_path = (const char *) getenv ("LD_RUN_PATH");
	      if (gld${EMULATION_NAME}_search_needed (lib_path, &n,
						      force))
		break;
	    }
	  lib_path = (const char *) getenv ("LD_LIBRARY_PATH");
	  if (gld${EMULATION_NAME}_search_needed (lib_path, &n, force))
	    break;
EOF
fi
```
