From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: core packages: long interpreter lines with long nix store path prefix
Date: Sun, 24 Jun 2018 16:00:17 +0000
Message-ID: <10854.c399766990@nixpkgs.nixlore.dev>
In-Reply-To: <10854@nixpkgs.nixlore.dev>
References: <10854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10854#issuecomment-399766990
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A citation from the @Profpatsch answer:

> nix is not really made for having the store deeper than
> in /nix/store, since shebang lines are restricted to 127 bytes
> by the linux kernel (see linux-headers…/include/linux/limits.h)
> As far as I know, having the nix store anywhere else is not supported.

May be one workaround to the default 127 shebang length limit
might be that in stead of using

    #!<a very long path to the program that runs the script>

the `/nix/store/<the world of Nix>` long path analogue
`<very long path to the /nix/store analogue>`
might be made accessible by

    export NIX_CUSTOM_STORE="<very long path to the /nix/store analogue>"

and the shebangs at the Nix scripts would look like

    #!/opt/nix_utilities/exec_script <the relative path within the classical /nix/store>

The `/opt/nix_utilities/exec_script` would read in the
value of the environment variable `NIX_CUSTOM_STORE` by doing

    bash -c "cd $NIX_CUSTOM_STORE ; <the relative path within the classical /nix/store>"

The `NIX_CUSTOM_STORE` might allow easy switching between
multiple Nix store instances.

It's just a wild, untested, idea.
Thank You for reading my comment.
