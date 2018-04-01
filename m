From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sun, 01 Apr 2018 23:00:26 +0000
Message-ID: <37252.c377823458@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-377823458
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: `product`s can no also be `open`, meaning additional fields in the attrset are ignored/checked as `any`.
This is required to check e.g. a few fields of a derivation attrset, which can have arbitrarily many key/value pairs.

An example can be found in [this WIP commit](https://github.com/Profpatsch/nixpkgs/commit/d74203a73651d2d404a4da5ae9b0bf87d5d4218d), adding a check for a `tests` meta-attribute, which contains derivations which themselves need to contain certain fields, like `name` and `meta.description`.
