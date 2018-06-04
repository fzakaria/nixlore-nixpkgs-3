From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib, nixos: fix module aliases in presence of defaults
Date: Mon, 04 Jun 2018 09:57:52 +0000
Message-ID: <40418.r125503668@nixpkgs.nixlore.dev>
In-Reply-To: <40418@nixpkgs.nixlore.dev>
References: <40418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40418#pullrequestreview-125503668
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I do not mind the changes, but I do mind about the use case.

Using `mkRenamedOptionModule` for non-option target will provide misleading documentation (`Alias of <option>…</option>`) suggesting that it exists a target option, which would not be documented anywhere.

I think you should fallback to manual handling of such renaming for such cases.
