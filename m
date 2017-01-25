From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add asOf helper
Date: Wed, 25 Jan 2017 14:12:35 +0000
Message-ID: <22058.c275117492@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-275117492
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think ultimately what I really want is super lightweight named channels that I can easily create/destroy/update on the fly 😄 I still don't have a good grasp of @edolstra's plans to abolish channels, but until we get that, I really find myself using something like this quite often.

Take e.g., @jwiegley who often complains (in the ##nix-darwin IRC channel) that the packages he uses in his shell environments break in master. Something like this allows him to lock particular ones that break in master to known-good versions, but to otherwise track master. If you use a lot of it, it becomes a bit of a maintenance pain, which is why we need to rethink how we do channels, but until then I think this at least gives us an "easy" way to hop across versions of nixpkgs without keeping half a dozen nixpkgs clones lying around.
