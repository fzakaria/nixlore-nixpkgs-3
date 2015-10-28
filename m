From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages markupsafe: 0.15 -> 0.23
Date: Wed, 28 Oct 2015 16:37:50 +0000
Message-ID: <10673.c151903515@nixpkgs.nixlore.dev>
In-Reply-To: <10673@nixpkgs.nixlore.dev>
References: <10673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10673#issuecomment-151903515
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use following trick to see how what packages changed:
- `$ nix-env -f . -qaP --drv-path > before`
- make changes
- `$ nix-env -f . -qaP --drv-path > after`
- `$ diff before after`
