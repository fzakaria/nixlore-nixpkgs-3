From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus activation still fails for user installed packages
Date: Wed, 09 Aug 2023 00:26:10 +0000
Message-ID: <27481.c1670481645@nixpkgs.nixlore.dev>
In-Reply-To: <27481@nixpkgs.nixlore.dev>
References: <27481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27481#issuecomment-1670481645
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I am having this problem as well. I share a base home-manager configuration that is customized for each of multiple systems that I use, some of which are NixOS and some of which have a different Linux "host OS" (Ubuntu & Arch).  Most of the day-to-day apps I used are made available through home-manager not the "host OS".

I observe that on Ubuntu and Arch, the environment of the user dbus session (as observed in `/proc`) includes an `XDG_DATA_DIRS` environment variable that includes `<user-home-dir-root>/.nix-profile/share`. DBus activiation works fine on these machines. However, on NixOS there is no such variable, only a setting for `XDG_DATA_HOME` which is set to `<user-home-dir-root>/.local/share`. (`<user-home-dir-root>` is the actual full path to the user's home directory, not this placeholder content...). DBus activation does not work on the NixOS machines.

This says to me that the way that NixOS sets up the user dbus session service is the problem. I presume on the other "host OS" machines the update of the environment to include Nix directories is done differently on a per-user basis that causes user services to have those environment settings where NixOS does not. I don't have time to investigate that further right now but offer this in the hope it might help anyone else looking into the problem before I get back to it.
