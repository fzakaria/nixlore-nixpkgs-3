From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-*-plugin icon-theme.cache problems
Date: Tue, 17 Apr 2018 10:29:55 +0000
Message-ID: <39057.c381939808@nixpkgs.nixlore.dev>
In-Reply-To: <39057@nixpkgs.nixlore.dev>
References: <39057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39057#issuecomment-381939808
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite a few packages have this issue (`nix-locate icon-theme.cache` shows them). While a bunch of packages remove it explicitly in `postFixup`, it would be nice to have a more general fix. `hicolor-icon-theme` has a setup hook that does this as well, maybe it should just be a build input for all these packages? I'm not sure about the correct approach here.
