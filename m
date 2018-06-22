From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: introduce `config.pythonPackageOverrides` for proper overrides
Date: Fri, 22 Jun 2018 00:43:20 +0000
Message-ID: <40417.c399286022@nixpkgs.nixlore.dev>
In-Reply-To: <40417@nixpkgs.nixlore.dev>
References: <40417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40417#issuecomment-399286022
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes and no.

No, since `pythonPackageOverrides` is a separate thing from overlays.
Yes, since `config.packageOverrides` is actually an overlay.
Yes, because you can compose `config.pythonPackageOverrides` too.
No, because you should be able to archive the same with current master infra, just with 4x code of this infra.
Yes, for the same reason.

See my examples and the discussion of the documentation above, overriding all versions of python in an overlay on master as discussed above should work, I think.
