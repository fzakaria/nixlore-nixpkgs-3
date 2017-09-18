From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Mon, 18 Sep 2017 21:19:28 +0000
Message-ID: <29295.rc139543575@nixpkgs.nixlore.dev>
In-Reply-To: <29295.rc139312023@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.rc139312023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r139543575
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
> @@ -77,21 +159,57 @@ in
> [...]
> +          GITOLITE_RC=.gitolite.rc
> +          GITOLITE_RC_DEFAULT=${rcDir}/gitolite.rc.default
> +          if ( [[ ! -e "$GITOLITE_RC" ]] && [[ ! -L "$GITOLITE_RC" ]] ) ||
> +             ( [[ -f "$GITOLITE_RC" ]] && diff -q "$GITOLITE_RC" "$GITOLITE_RC_DEFAULT" >/dev/null ) ||
> +             ( [[ -L "$GITOLITE_RC" ]] && [[ "$(readlink "$GITOLITE_RC")" =~ ^/nix/store/ ]] )
> +          then
> +        '' + rcSetupScriptIfDefaultFileOrStoreSymlink +
> +        ''

> I don't think we can do the former. It would break existing installations that have customized .gitolite.rc,

My thinking is that either we error out if .gitolite.rc is customized when upgrading to NixOS 17.09, or the manageGitoliteRc option would have to be turned off by default.

Hm, defaulting manageGitoliteRc to false is an easy way to not cause breakage...

Release notes for NixOS 17.09 is in nixos/doc/manual/release-notes/rl-1709.xml.
