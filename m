From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: dont warn loaOf for home-manager namespace
Date: Mon, 13 Jan 2020 14:52:13 +0000
Message-ID: <77575.c573700488@nixpkgs.nixlore.dev>
In-Reply-To: <77575@nixpkgs.nixlore.dev>
References: <77575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77575#issuecomment-573700488
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu that only fixes the warning producing definitions inside home-manager modules. If user sets any of those options in their `home.nix` to list, they will still see the warning.

@rycee will need to decide which of these variants they want:
* improving the warning using `_mergeWithAttrNames` exposed from `lib.types.loaOf` as described above
* improving the warning by overriding the whole merge method
* ignoring the warning imprecision, letting users figure it out for themselves
