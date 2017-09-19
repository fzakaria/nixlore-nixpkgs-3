From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Tue, 19 Sep 2017 06:25:27 +0000
Message-ID: <29295.rc139605609@nixpkgs.nixlore.dev>
In-Reply-To: <29295.rc139312023@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.rc139312023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r139605609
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

> This will not fulfill your original intent of making users "aware of the change from imperative to declarative config from the start". :)

Well, there is less need to be aware of something if it doesn't happen :-)

> And it feels less "natural" for NixOS.

Agreed. But since it is a breaking change, we could let the transition go over one release cycle instead of introducing breakage right away. So for NixOS 17.09 the manageGitoliteRc option (=false) is introduced (and mentioned in the release notes). Then for NixOS 18.03 the default can be changed.

> Do I just prepare a PR for them as well? Should it be a separate PR, or it needs to be included in this one?

A separate commit in this PR is preferred.
