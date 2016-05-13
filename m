From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: add misssing which dependency
Date: Fri, 13 May 2016 14:01:35 +0000
Message-ID: <15432.c219051368@nixpkgs.nixlore.dev>
In-Reply-To: <15432@nixpkgs.nixlore.dev>
References: <15432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15432#issuecomment-219051368
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tdimiduk to elaborate on @FRidh's comment: simply adding `which` to the expression parameters does nothing. You either need to ensure that which ends up in the `xonsh` wrapper `PATH` (adding to `propagatedBuildInputs` may do this, I've not looked it up) or substitute calls to `which` in the source with `${which}/bin/which`.
