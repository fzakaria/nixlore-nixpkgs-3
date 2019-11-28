From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 23:00:53 +0000
Message-ID: <74242.c559615957@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#issuecomment-559615957
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > python3.pkgs.pygobject3
> 
> Still `ModuleNotFoundError: No module named 'gi'`

The easiest way to ensure the package is included is to use python with the package: `(python3.withPackages (pp: with pp; [ pygobject3 ]))`
