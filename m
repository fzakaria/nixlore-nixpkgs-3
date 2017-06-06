From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell uses hobbled bash in user PATH
Date: Tue, 06 Jun 2017 18:26:45 +0000
Message-ID: <26427.c306575393@nixpkgs.nixlore.dev>
In-Reply-To: <26427@nixpkgs.nixlore.dev>
References: <26427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26427#issuecomment-306575393
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is mostly desirable behaviour, as it will more accurately match the environment that derivations are built in. Is there a good reason you need to launch another bash instance within a nix-shell? You may want to consider using `/run/current-system/sw/bin/bash` instead of `bash` in such cases.
