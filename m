From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix cairocffi build
Date: Thu, 07 Mar 2019 19:44:28 +0000
Message-ID: <56839.c470666732@nixpkgs.nixlore.dev>
In-Reply-To: <56839@nixpkgs.nixlore.dev>
References: <56839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56839#issuecomment-470666732
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @avnik I'd propose to add an `cairoffi_1` package as well (similar to `cairosvg1`) to retain Python 2 support for now. This affects `thumbor`, `graphite-web` and `cairosvg1` and I think it's too early to drop Python 2 support if some dependants still need it.

Also wondering if the Python update script should contain some functionality to actually test the package before bumping it (and pushing this to master).
