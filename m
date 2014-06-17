From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix vimPlugins
Date: Tue, 17 Jun 2014 22:02:06 +0000
Message-ID: <2984.c46371642@nixpkgs.nixlore.dev>
In-Reply-To: <2984@nixpkgs.nixlore.dev>
References: <2984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2984#issuecomment-46371642
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the last option doesn't work. Because all plugins have `doc/tags` folder.

Anyway I think the best solution so far is adding:
```
      ensureDir $out/vim-plugins/plugin                                         
      echo "set runtimepath^=$out/vim-plugins/${path}" > $out/vim-plugins/plugin/${path}.vim
```
to `installPhase`. I.e. it adds `<profile>/vim-plugins/plugin/<pluginname>.vim` file which is loaded by vim automatically and that file adds real path to a plugin into a `runtimepath` (same as `rtp`)

It works perfectly for `nix-env`. However, it doesn't work for `systemPackages` because `vim-plugins` directory is not symlinked into `/run/current-system/sw/`

Thoughts?
