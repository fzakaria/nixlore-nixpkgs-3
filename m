From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.fzf-vim: automatically add fzfWrapper
Date: Sun, 17 Feb 2019 10:29:52 +0000
Message-ID: <52685.c464439671@nixpkgs.nixlore.dev>
In-Reply-To: <52685@nixpkgs.nixlore.dev>
References: <52685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52685#issuecomment-464439671
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just adding `"fzfWrapper"` to the dependencies of `fzf-vim` didn't work.

Can you recheck, please? I just tried this with the following expression on master (dee617cb9775ac9b10745ba412a3cb6ee7cdc75a):

``` nix
with import ./. { };

vim_configurable.customize {
  name = "vim";
  vimrcConfig.vam = {
    knownPlugins = pkgs.vimPlugins;
    pluginDictionaries = [
      { name = "fzfWrapper"; }
      { name = "fzf-vim"; }
    ];
  };
}
```

With this VIM the commands `:Files`, `:GFiles` and `:GFiles?` work fine.

EDIT: I misunderstood your comment I guess, I'll check if this is still the case as well :)
