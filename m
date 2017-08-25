From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix zsh completions
Date: Fri, 25 Aug 2017 07:57:38 +0000
Message-ID: <28550.c324850295@nixpkgs.nixlore.dev>
In-Reply-To: <28550@nixpkgs.nixlore.dev>
References: <28550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28550#issuecomment-324850295
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh i am not sure how this fixes the completion issue. According to my investigation `autoload -U compinit && compinit` needs to be run *after* the fpath loop.

If `promptInit`is included later on, how does this solve the issue?

my workaround currently looks like this:
```nix
{
 programs.zsh = {
    enable = true;
    enableCompletion = false ; #manually at the end to avoid running autoload twice
    interactiveShellInit = ''
      ...
      # Auto-Completion
      for p in ''${(z)NIX_PROFILES}; do
        fpath+=($p/share/zsh/site-functions $p/share/zsh/$ZSH_VERSION/functions $p/share/zsh/vendor-completions)
      done
      autoload -U compinit && compinit
    '';
}
```
