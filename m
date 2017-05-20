From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No man page for pg_dump
Date: Sat, 20 May 2017 06:09:36 +0000
Message-ID: <25928.c302853698@nixpkgs.nixlore.dev>
In-Reply-To: <25928@nixpkgs.nixlore.dev>
References: <25928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25928#issuecomment-302853698
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed now in 029125b973e4c44b20e288d43dfb9a46b18e3ef7. However I would like not to backport this at the moment, as it moves some files from one output to another, which might break other peoples setup. To get manpages in 17.03 or 17.09, just add `postgresql.doc` to `systemPackages`. Packages in `systemPackages` will only install the `man` output not the `doc` output of packages, this can be changed by `environment.extraOutputsToInstall = [ "doc" ];` in `configuration.nix`
