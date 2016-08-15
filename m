From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add NixOS modules search logic into libkmod
Date: Mon, 15 Aug 2016 15:50:12 +0000
Message-ID: <17738.c239840443@nixpkgs.nixlore.dev>
In-Reply-To: <17738@nixpkgs.nixlore.dev>
References: <17738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17738#issuecomment-239840443
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I like this less than what I have proposed, that's why:
1. I think we want to go away from setting `MODULES_DIR` everywhere -- it's error-prone and it's a constant after all. That means hardcoding it, and because it's really a constant it's a good idea in my opinion;
2. Simultaneously, we want to save an ability of `kmod` nixpkgs package to work with `/lib/modules` on non-NixOS system;
3. Therefore, we would need to implement the same logic in `kmod` -- try one path first, then if it's not found fall back to another (`/lib/modules`);
4. When it's done it makes no sense to make a union of directories when `kmod` can already search them in order.
