From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Thu, 21 Jun 2018 09:15:54 +0000
Message-ID: <41723.c399033851@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-399033851
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't take a look at the exact dependency graphs, but one possible way to minimize size and dependencies could be to strip some of the applications [inside the makeBinPath](https://github.com/NixOS/nixpkgs/pull/41723/files#diff-41442c66ecdb73bc35ec99e2717288e2R36), depending on a feature flag. However, this could possibly mean there'll be two variants of udisk on desktop systems present, and the slimmed-down variant will just fail on some filesystem and partitioning-related actions.

Not enabling udisks2 service by default on headless systems seems to be the more sane approach IMHO.
