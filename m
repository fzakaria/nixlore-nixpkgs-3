From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] updating jetbrains channels; made unknown channel error non-fatal
Date: Tue, 19 Sep 2017 06:06:51 +0000
Message-ID: <29312.c330438888@nixpkgs.nixlore.dev>
In-Reply-To: <29312@nixpkgs.nixlore.dev>
References: <29312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29312#issuecomment-330438888
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth AFAICT the chromium stuff is in base32, as is the majority of hashes in nixpkgs, as well as previous jetbrains/idea expressions. The reason is simple, base32 is more compact for manual edits and we're not really supposed to add generator scripts such as this into the tree, even though we continue to do so. This is also why we have `nix-hash` to help with the conversion. Regarding the academic discussion surrounding `nix-lint`: sure when there is such a thing that would be great but there isn't so lets make the generator follow majority rule. Right now AFAIK we only have `nixpkgs-lint` which doesn't check the hash, perhaps it should.
