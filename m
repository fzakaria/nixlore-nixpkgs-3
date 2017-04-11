From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME with multiple certificates for a single domain
Date: Tue, 11 Apr 2017 16:26:19 +0000
Message-ID: <24731.c293318244@nixpkgs.nixlore.dev>
In-Reply-To: <24731@nixpkgs.nixlore.dev>
References: <24731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24731#issuecomment-293318244
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your analysis and the PR. :+1: I've been sharing the main certificate between services by placing the service users in a new group.

Regarding the challenge directory, I think your first suggestion makes a lot of sense. :+1: 

We have some more issues with our current ACME module. For instance, because we are using simp_le, we don't support dns-01 challenges yet. I've been thinking about replacing simp_le with dehydrated or acme.sh. Do you maybe have an opinion on that?

This would mean a major refactoring of the module, though, and the certificates and keys will probably be placed in different files/directories.
