From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Mon, 07 Aug 2017 14:03:23 +0000
Message-ID: <27672.c320672367@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-320672367
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very weird---https://github.com/NixOS/nixpkgs/pull/27672/files#diff-ae6d7fc8f1059168bd391972ef177c31R70 should do the trick. When developing this, a lack of respecting that up caused the Linux stdenv to fail to build at all, so the current issue must be especially subtle.

Also, I'm fine reverting this, especially as the next cross PR won't be ready for a while.
