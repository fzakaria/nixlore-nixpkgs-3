From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[RFC]_mkDerivation:_support_version_suffix,_whi?= =?utf-8?q?ch_is_part_of_derivation_nam=E2=80=A6?=
Date: Tue, 17 Dec 2019 10:39:45 +0000
Message-ID: <75813.c566485519@nixpkgs.nixlore.dev>
In-Reply-To: <75813@nixpkgs.nixlore.dev>
References: <75813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75813#issuecomment-566485519
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Thanks for your effort.

What is the goal of having a version suffix?

The `pre` versions are not good because you don't know the next version until it is released. Even if it was announced, a patch release might be needed.

I don't like the `YYYY.MM.DD` syntax. ISO 8601 defines a standard that is commonly used. It can be recognized as a date and parsed by tools like repology. https://xkcd.com/1179/

Should the derivation name and meta.name differ? Might be less confusing if they don't.
