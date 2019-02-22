From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: doc: include all modules in manual generation
Date: Fri, 22 Feb 2019 00:08:27 +0000
Message-ID: <56020.c466220408@nixpkgs.nixlore.dev>
In-Reply-To: <56020@nixpkgs.nixlore.dev>
References: <56020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56020#issuecomment-466220408
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps gradual enable is needed - first add option with `false` as default, then set it by default true in `nixos-generate-config`, then change default after a few releases.

Well, since adding descriptions to your custom options is a backwards-compatible change I think this breakage is of okay kind.

But for convenience sake, I think, a better approach is to just change that "has no description" error into a warning. The new commit does that.
