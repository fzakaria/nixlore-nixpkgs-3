From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-engines.table: fix after update of settings infrastructure
Date: Sat, 01 Jun 2019 11:26:04 +0000
Message-ID: <61978.c497936568@nixpkgs.nixlore.dev>
In-Reply-To: <61978@nixpkgs.nixlore.dev>
References: <61978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61978#issuecomment-497936568
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I would expect the standard constructor to work: [ibus/ibus:bindings/pygobject/gi/overrides/IBus.py@`82a728d`#L155-L174](https://github.com/ibus/ibus/blob/82a728de97308f6ce36c814e30a292f96e76cc13/bindings/pygobject/gi/overrides/IBus.py#L155-L174)
> 
> Perhaps adding ibus to `(python3.withPackages (pypkgs: with pypkgs; [ pygobject3 ]))` might help.

And that will not be enough since we are not actually building overrides in ibus.
