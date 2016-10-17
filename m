From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Mon, 17 Oct 2016 18:26:25 +0000
Message-ID: <19496.c254291404@nixpkgs.nixlore.dev>
In-Reply-To: <19496@nixpkgs.nixlore.dev>
References: <19496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496#issuecomment-254291404
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One option might be: expose the "extender" function as `extend` instead of `packageOverrides`, and provide a warning that `packageOverrides` is deprecated and `extend` should be used instead, that way we can preserve the old interface for a while, _and_ we can start to standardize on `extend` for extensions (as we have standardized on `override` being the function that overrides package arguments).
