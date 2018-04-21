From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: haskell: allow overriding all package sets at once
Date: Sat, 21 Apr 2018 18:44:50 +0000
Message-ID: <39309.r114180314@nixpkgs.nixlore.dev>
In-Reply-To: <39309@nixpkgs.nixlore.dev>
References: <39309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39309#pullrequestreview-114180314
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Very cool, I like it!

The only minor nitpick I have is that `haskell.overrides` sounds like it would be applied to all attribute sets inside of `haskell`, which includes `haskell.compiler` in particular, but the overrides are not applied there. And they shouldn't be! I'm just wondering whether people will be confused by name of the function.

`packageOverrides`, maybe?

Anyhow, I don't feel strongly about this issue.

Reviewed-by: peti <peti@users.noreply.github.com>
