From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update cargo builder to fetch registry dynamically.
Date: Fri, 11 Aug 2017 12:25:17 +0000
Message-ID: <27964.c321799338@nixpkgs.nixlore.dev>
In-Reply-To: <27964@nixpkgs.nixlore.dev>
References: <27964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27964#issuecomment-321799338
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In its current form, this PR breaks all existing Rust packages in an unobvious way. Due to the transition from registry.index to local-registry, the required format of the deps derivation has changed. This means we need new depsSha256 checksums everywhere.

I'd personally prefer to rename this attribute (e.g., cargoDepsSha256) so that old Rust builds print a clear error message.
