From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Tue, 13 Feb 2018 04:04:43 +0000
Message-ID: <34872.rc167756248@nixpkgs.nixlore.dev>
In-Reply-To: <34872.patch.c5ca4af66a81@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev> <34872.patch.c5ca4af66a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#discussion_r167756248
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/conda/default.nix b/pkgs/development/interpreters/conda/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +, libselinux
> +, xorg
> +# Conda installs its packages and environments under this directory
> +, installationPath ? "~/.conda"
> +# Conda manages most pkgs itself, but expects a few to be on the system.
> +, condaDeps ? [ stdenv.cc xorg.libSM xorg.libICE xorg.libXrender libselinux ]
> +# Any extra nixpkgs you'd like available in the FHS env for Conda to use
> +, extraPkgs ? [ ]

This can be extended with an overlay as such:
```
$ cat ~/.config/nixpkgs/overlays/conda.nix                                                                                 ~/src/nixpkgs
self: super:
{
  conda = super.conda.override {
    extraPkgs = [ self.sssd self.firefox ];
  };
}

$ conda-shell
$ ls -l /usr/bin/firefox
lrwxrwxrwx 1 nobody nogroup 78 Dec 31  1969 /usr/bin/firefox -> /nix/store/a258dljnrj0chhnb6dpir2106yimfkb9-conda-shell-usr-target/bin/firefox

$ ls -l /usr/lib/sssd/libsss_krb5.so
lrwxrwxrwx 1 nobody nogroup 90 Dec 31  1969 /usr/lib/sssd/libsss_krb5.so -> /nix/store/a258dljnrj0chhnb6dpir2106yimfkb9-conda-shell-usr-target/lib/sssd/libsss_krb5.so
```

We could condense `condaDeps` and `extraPkgs` into one for simplicity, though they're both overridable in an overlay.  I think logically the first one is more for "you're almost certainly going to need this" and the 2nd one is more for user tools like git/emacs, but don't feel too strongly either way.
