From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Sun, 17 Sep 2017 21:40:11 +0000
Message-ID: <29295.rc139321981@nixpkgs.nixlore.dev>
In-Reply-To: <29295.rc139312023@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.rc139312023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r139321981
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

> Could you elaborate? I don't see it. Nix and shell conditions operate on different data.

Perhaps I described it wrong. A concrete example of what I'm thinking of is replacing

```
'' + rcSetupScriptIfDefaultFileOrStoreSymlink +
```
(which has a long name and a if/else in its implementation)

with

```
${lib.optionalString cfg.manageGitoliteRc ''
  echo "warning message"   # or echo "${warningMessage}" if you don't want multi-line shell code here in the .nix file
''}
```

In other words, I find some of the abstractions in this code too abstract. (But yes, that does probably add a blank line in case the condition is false.)

> I'm pretty sure it's important. The thing it, gitolite setup creates a default .gitolite.rc file if it doesn't exist. So all existing users of gitolite will already have it. And we don't want to bug them with warnings if they didn't actually make any customizations to the file, or make them wonder why their declarative configuration doesn't work, in case they add it and don't notice the warning.

Good point. Though I figured now that there is a manageGitoliteRc option the warning message could be turned into an error, and that users perhaps better be made aware of the change from imperative to declarative config from the start. Even if they didn't make a change to the file. But OK, I get your reasoning.

> Embedding ${cfg.extraGitoliteRc} into the shell script creates a danger of misinterpretation of its contents by the shell (if it has a lone EOF line, for some reason). My approach doesn't have this problem.

You can use ```echo '${foo}' > file``` if you don't like using heredoc. (You can also use a more special string than EOF. THIS_ENDS_THE_FILE for example?)
