From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce hydra errors
Date: Wed, 13 May 2015 12:05:50 +0000
Message-ID: <7830.c101642622@nixpkgs.nixlore.dev>
In-Reply-To: <7830@nixpkgs.nixlore.dev>
References: <7830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7830#issuecomment-101642622
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't rely on environment variables anymore. In restricted mode (which Hydra now uses) `getEnv` always returns an empty string.

Also, doesn't this cause those packages to be evaluated and added as Hydra builds, even though they're marked as broken/unsupported? Maybe it's better to catch these failures in release-lib.nix and return `null` for the corresponding job attribute.
