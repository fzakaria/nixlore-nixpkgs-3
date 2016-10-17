From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Mon, 17 Oct 2016 18:16:57 +0000
Message-ID: <19496.c254288806@nixpkgs.nixlore.dev>
In-Reply-To: <19496@nixpkgs.nixlore.dev>
References: <19496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496#issuecomment-254288806
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only hesitance I have is that (if I'm reading this right) it'll break existing uses of `packageOverrides` (as, up to this point, that function expects as its argument a unary function, as opposed to a binary function). I'm not sure what the best way is to proceed with this just yet, though I think the transition should be made _somehow_.

Would it be possible to, perhaps with more verbose code, provide a backwards compatible interface, and warn the user to supply the `(self: super: { ... })` style argument? We could consider the old style deprecated and remove support for it in the future.

Alternatively, maybe the error that people would see with the present code would be sufficient to clue them in. I feel like I might be over stepping my privileges in making that judgement call, though.
