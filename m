From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a way to customize the xdg-user-dirs
Date: Fri, 12 Jan 2018 23:34:41 +0000
Message-ID: <33282.c357383680@nixpkgs.nixlore.dev>
In-Reply-To: <33282@nixpkgs.nixlore.dev>
References: <33282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-357383680
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a duplicate of #16200.

The environment variable `$XDG_CONFIG_DIRS` determines the search paths for `user-dirs.defaults`. This is currently [defined](https://github.com/NixOS/nixpkgs/blob/bd562949cfa82b76ef5959bd53ee9596bc35e705/nixos/modules/programs/environment.nix#L43) as a profile-relative path variable. For this to work, I think it would also need to define `/etc/xdg` as a profile non-relative path so that a module could produce the `user-dirs.defaults` file in that path.
