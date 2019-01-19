From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Sat, 19 Jan 2019 11:51:13 +0000
Message-ID: <54266.c455773523@nixpkgs.nixlore.dev>
In-Reply-To: <54266@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#issuecomment-455773523
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a few notes on the merging strategy and the naming aspect.

 - `merge` is vague as there is not a simple merge strategy as you might have noted in NixOS. I suggest renaming it to `recUpdate` or `recursiveUpdate`.
 - Instead of naming things `_merge_<name> = true`, use an attribute set which mirror all the other attributes names, such as `_merge.<name> = true;`. This way this special attribute set can always be considered as being recursively updated, and aggregates all the names which have to be recursively updated as well.
 - Use `recursiveUpdateUntil`.

I still have to think on whether I like this approach or not.
