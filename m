From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: matplotlib: add needed inputs and set framework flag for darwin
Date: Sun, 22 Nov 2015 19:21:56 +0000
Message-ID: <10542.c158790962@nixpkgs.nixlore.dev>
In-Reply-To: <10542@nixpkgs.nixlore.dev>
References: <10542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10542#issuecomment-158790962
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. But not sure, what would be the proper fix at upstream.

Matplotlib has OS X specific check that some features only work when it's installed on a "darwin framework python". Here I disable that check with patch, because Nixpkgs python does build "darwin framework".

@pikajude What would you think? Should Nix build a such Python on darwin that matplotlib's framework check passes, or should be request a flag from upstream to disable that check?

https://github.com/matplotlib/matplotlib/blob/master/src/_macosx.m#L6264
