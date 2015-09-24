From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Use callPackage where possible
Date: Thu, 24 Sep 2015 12:31:21 +0000
Message-ID: <9869.c142914897@nixpkgs.nixlore.dev>
In-Reply-To: <9869@nixpkgs.nixlore.dev>
References: <9869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9869#issuecomment-142914897
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the duplicates are only when querying and the derivations are identical. There seems to be some heuristics that removes the duplicates, but it doesn't work when there are multiple attributes outside the top-level attrmap. Maybe the usage of `makeOverridable` makes it think they're different even though they evaluate to the same derivation path (they likely contain different added fields).
