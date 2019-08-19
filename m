From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: fix malformed meta.maintainers
Date: Mon, 19 Aug 2019 10:19:32 +0000
Message-ID: <66842.c522506893@nixpkgs.nixlore.dev>
In-Reply-To: <66842@nixpkgs.nixlore.dev>
References: <66842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66842#issuecomment-522506893
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@1000101 I was processing packages.json to sort maintainers by the count of their packages, and there were `meta.maintainers` lists that contained lists or contained just plain strings, instead of being the expected lists of attrsets.

As you know, Nix handles identifiers starting with digits differently than those starting with letters. To prevent this error in the future, one option would be to rename your attribute. It's fine to keep it like this, you just have double-check every time that you put an attrset instead of a string into the maintainers field.

@sterfield In that case, I'll keep you as maintainer, because you will eventually receive notifications when changes are proposed to sickrage. If you are not any longer a user of nixpkgs and sickrage in particular, feel free to remove yourself as a maintainer.
