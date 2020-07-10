From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsclient does not work in Nix shells due to changed TMPDIR
Date: Fri, 10 Jul 2020 14:01:36 +0000
Message-ID: <55201.c656692616@nixpkgs.nixlore.dev>
In-Reply-To: <55201@nixpkgs.nixlore.dev>
References: <55201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55201#issuecomment-656692616
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact I’m still hitting this issue myself when running `git flow` commands in a Nix shell: when it tries to open my `$EDITOR`, which is some `emacsclient` command, it does not find the server. As I’m not alone to encounter this issue, let’s reopen it!

I’ll take a look on the `programs.direnv.enableNixDirenvIntegration` option to see what’s going on. It does not seem to be available in the `release-19.09` branch for me to try it though—I cannot upgrade to NixOS 20.03 until September because I’m on a slow VSAT link at the moment and need to wait for the upgrades to come by the next postal mail… :smile:
