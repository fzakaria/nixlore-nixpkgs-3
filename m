From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Sun, 17 Sep 2017 14:31:54 +0000
Message-ID: <29295.rc139312023@nixpkgs.nixlore.dev>
In-Reply-To: <29295.patch.d6e496abe932@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.patch.d6e496abe932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r139312023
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

Hm, this mixing of Nix and shell looks more complicate than necessary, I think. There is at least one if/else in Nix+sh that cancel each other out, if you take another look.

I think using this style when expanding nix values inside strings is more readable:
```
  ''hey, a nix value ${var} in the middle of the text''
```
IMHO, the added complexity of checking if .gitolite.rc is unchanged is not worth it. Personally, I'd say "given that manageGitoliteRc is set, is .gitolite.rc a symlink to nix store? If yes, update file, else complain."

If you make some of these changes, all of "rcDir, rcDirScript, rcAppendFile, rcAppendText" can become just "rcFile":
```
rcFile = runCommand "gitolite.rc" {}
  ''
    export HOME=gitolite-home
    mkdir -p gitolite-home/.gitolite/logs
    ${gitolite}/bin/gitolite print-default-rc > "$out"

    cat << EOF >> "$out"

    ${cfg.extraGitoliteRc}
    EOF
  ''
```
Love the documentation!
