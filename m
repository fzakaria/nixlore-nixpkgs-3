From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make mariadb conform to multiple-outputs
Date: Thu, 25 Jun 2015 10:39:24 +0000
Message-ID: <8494.c115206888@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-115206888
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it shouldn't be part of stdenv, it should be a Nix feature. It's scanning all outputs for references anyway so it might as well check for disallowed references. In fact it already does: `allowedReferences` can specify output names (e.g. `allowedReferences = ["out"]`). However, you can't specify allowed references per output yet.
