From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Fri, 13 Oct 2017 16:00:16 +0000
Message-ID: <9415.c336494579@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-336494579
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have any luck trying to get my Debian MESA OpenGL library to work with Nix executables.  What did work though was just using the Nix MESA OpenGL with the Nix executables.

```bash
sudo bash -c "$(declare -p); nix-build -A 'mesa_noglu.drivers' $HOME/.nix-defexpr/channels/nixpkgs -o /run/opengl; mv -T /run/opengl-driver{s,}"
```

This just creates a symlink from */run/opengl-driver* to the *drivers* output of the Nix `mesa_noglu` package and registers it with the garbage collector.  `nix-build` suffixes the output with *-drivers*, so we have to change that to *-driver* (this was missing as noted by @woffs later in the first version)..

The `$(declare -p)` bit imports the users environment into the superuser's environment.  Useful as likely Nix is installed in single-user mode and the superuser won't be setup correctly to use it.
