From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.google_cloud_storage: propagate setuptools
Date: Sat, 12 Oct 2019 19:47:09 +0000
Message-ID: <70900.c541356023@nixpkgs.nixlore.dev>
In-Reply-To: <70900@nixpkgs.nixlore.dev>
References: <70900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70900#issuecomment-541356023
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> python.pkgs.google_cloud_storage requires setuptools at runtime.
> This looks like a pattern used in other parts of the google bindings aswell, so we might want to fix those too

@flokli Whatever depends on `google_cloud_storage` that also needs `setuptools` will have this requirement satiated transitively because it's propagated here. So likely we won't notice it being an issue. Can we fix them all here?
