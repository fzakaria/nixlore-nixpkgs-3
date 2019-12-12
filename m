From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdeApplications: kcalcore dependencies fix
Date: Thu, 12 Dec 2019 23:25:41 +0000
Message-ID: <75533.c565232214@nixpkgs.nixlore.dev>
In-Reply-To: <75533@nixpkgs.nixlore.dev>
References: <75533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75533#issuecomment-565232214
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyanloutre we updated poppler and it broke it, see https://github.com/KDE/kitinerary/commit/5e001bf0cc7651c4cbc2c43f4fc14e41bbfc71d6.
That patch doesn't apply though, but the conflict is just an include.
But even after this it doesn't build because other fixes need to be applied related to poppler.


Perhaps we can just override `src` to the latest released version.
