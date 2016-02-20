From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Sat, 20 Feb 2016 16:41:40 +0000
Message-ID: <13134.c186647878@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-186647878
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ echo $XDG_DATA_DIRS
/home/adam/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
```

I'm not sure what the `share/mime` directory is that you're talking about, @iyzsong, but it looks like it's not there. Should the `shared-mime-info` package be responsible for updating that environment variable?

Also I should mention that `shared-mime-info` doesn't work if it's installed via the [method documented to keep multiple packages up to date at once](https://nixos.org/wiki/Howto_keep_multiple_packages_up_to_date_at_once). So it only works if explicitly installed via `nix-env -i`.
