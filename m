From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Mon, 18 Sep 2017 08:20:07 +0000
Message-ID: <29295.rc139359744@nixpkgs.nixlore.dev>
In-Reply-To: <29295.rc139312023@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.rc139312023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r139359744
X-GitHub-Login: pvgoran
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

> In other words, I find some of the abstractions in this code too abstract. (But yes, that does probably add a blank line in case the condition is false.)

While not ideal, I find that the approach (using named shell script fragments) is the best way (known to me) to convey the intent of the code. Embedding Nix if-then-else inside shell's if-then-else would look messy and confusing. (And we can't use `optionalString` instead of if-then-else, because shell syntax doesn't allow us to leave then- or else- branch empty.)

> ... the warning message could be turned into an error ...

Does this mean "exit with error", or just "write journal message with loglevel 3 instead of 4"?

> You can use echo '${foo}' > file if you don't like using heredoc.

I found a way to properly escape it:

```
      optionalString (cfg.extraGitoliteRc != "") ''
        echo ${escapeShellArg ''

          # Added by NixOS:
          ${removeSuffix "\n" cfg.extraGitoliteRc}

          # per perl rules, this should be the last line in such a file:
          1;
        ''} >>"$out/gitolite.rc"
      '';
```

Does this look better? It's a bit too heavy with nested code-inside-strings, but it's somewhat shorter, and doesn't use additional variables.
