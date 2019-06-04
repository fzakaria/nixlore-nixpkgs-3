From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamy: 2.1.1 -> 2.3.2
Date: Tue, 04 Jun 2019 06:28:17 +0000
Message-ID: <62613.r245251286@nixpkgs.nixlore.dev>
In-Reply-To: <62613@nixpkgs.nixlore.dev>
References: <62613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62613#pullrequestreview-245251286
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Instead of `deps.nix` (bit of a pain to maintain and sometimes significant in size), it looks like upstream moved to new go mod goodness (`go.mod` and `go.sum` indicate this), so instead of `buildGoPackages` and `deps.nix` you can use `buildGoModule` and `modSha256`.  Bonus is we aren't duplicating upstream's information about pinned dependencies :).

EDIT: oops missed @marsam's comment, which suggests this as well :).
