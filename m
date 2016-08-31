From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages potentially breaking version parsing
Date: Wed, 31 Aug 2016 23:10:40 +0000
Message-ID: <18162.c243930130@nixpkgs.nixlore.dev>
In-Reply-To: <18162@nixpkgs.nixlore.dev>
References: <18162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18162#issuecomment-243930130
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes That seems like the most reasonable solution to me. We'd still have to work out a migration path for the existing packages, though - the version and/or package name 'jump' would still be there.

As a side-note, I'm currently writing a version parser for a Nix-related project that also correctly understands 'non-compliant' versions, and there are quite a few weird edge cases. I think that for these kind of purposes, specifying a `meta.version` would also help a lot.
