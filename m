From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Proposal: Engineering a Common "Plugin" Infrastructure
Date: Sat, 04 May 2019 20:30:20 +0000
Message-ID: <59344.c489363104@nixpkgs.nixlore.dev>
In-Reply-To: <59344@nixpkgs.nixlore.dev>
References: <59344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59344#issuecomment-489363104
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Misc wishlist: It would be nice if `enableDebugging` worked properly across package sets (where appropriate).

Edit:
Possible mechanism: enableDebugging should check if the target package has an enableDebugging attribute, if yes it should call it - this should be nailed down as an api convention.

Currently what I'm doing for plugin sets is merging a `.pkgs` attribute into to the package sets base overlay and merging it into `.callPackage`'s  scope. So maybe functions that rely on overriding something should also override it in a pkgs passed to these, but that sounds kind of messy.
