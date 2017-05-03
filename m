From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stable channel on top of release-XX.XX branches
Date: Wed, 03 May 2017 13:57:52 +0000
Message-ID: <25479.c298918688@nixpkgs.nixlore.dev>
In-Reply-To: <25479@nixpkgs.nixlore.dev>
References: <25479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25479#issuecomment-298918688
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also @shlevy's https://github.com/NixOS/nixpkgs/pull/24799, which had a slightly different design. My concern (from the previous ticket) about them being on the exact same hash is that I expect it'll be pretty hard to ensure that an entire package set passes all criteria at once, especially when the people working on one part (Linux) of it have no way to test on the other. Until we have a good way for people to test stuff (without waiting half a day for Hydra to notice a change and start building, which is awful for iteration times) on both major supported platforms, I don't think it's realistic to expect everything to work at the same commit.

Of course, if someone wants to prove me wrong, I'd love to see everyone at the same place, but it just seems unlikely to work in practice, and more likely to cause frustration to Linux folks saying "wtf where are the [5, busy] Darwin people and why aren't they fixing these bugs that are blocking the NixOS channel??? I'm just going to turn off their jobs until they get their shit together"
