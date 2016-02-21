From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Sun, 21 Feb 2016 01:52:51 +0000
Message-ID: <13134.c186718068@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-186718068
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This look correctly, the environment variable is set by some NixOS modules.

Sorry,  for `share/mime` I don't mean the path but the contents.
if you install it as a system package (by using `environment.systemPackages`),
then under `/run/current-system/sw/share/mime` there should be some
directories (aliases, audio, etc.) from `shared-mime-info`, and also a `mime.cache` file.
 And I think if any directory in the XDG_DATA_DIRS has those contents, it should work fine.

Could you have a look what contents are under `~/.nix-profile/share/mime, /nix/var/nix/profiles/default/share/mime and /run/current-system/sw/share/mime`?
particularly if `mime.cache`is a symlink to the `shared-mime-info`?
