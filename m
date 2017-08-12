From: "jwoudenberg" <jwoudenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Sat, 12 Aug 2017 16:39:11 +0000
Message-ID: <24314.c321991867@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-321991867
X-GitHub-Login: jwoudenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hoping someone could help me with my attempt to add [pass autocompletions](https://www.passwordstore.org/). By way of experiment I started by overriding the current pass derivation with a `preInstall` attribute that copies over the fish completions.
```nix
{
  pass_with_completions = lib.overrideDerivation pass (oldAttrs: {
    preInstall = ''
      # fish completions
      mkdir -p "$out/share/fish/vendor_completions.d"
      cp "src/completion/pass.fish-completion" "$out/share/fish/vendor_completions.d/pass.fish"
    '';
  });
}
```
In the above I have attempted following the same approach used for adding `fzf` in this PR, but I must be doing something wrong because `fish` is not picking up on the completions on its own. I do see the completions file appearing at `/nix/store/<has>-password-store-1.7/share/fish/vendor_completions.d/pass.fish` and when I source that file manually the completions start working. I'm running a fully updated version of channel `17.03`. Any help would be greatly appreciated!
