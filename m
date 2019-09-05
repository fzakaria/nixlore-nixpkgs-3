From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] README.md: improve content
Date: Thu, 05 Sep 2019 16:02:27 +0000
Message-ID: <67962.rc321351517@nixpkgs.nixlore.dev>
In-Reply-To: <67962.rc320571383@nixpkgs.nixlore.dev>
References: <67962@nixpkgs.nixlore.dev> <67962.rc320571383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67962#discussion_r321351517
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/README.md b/README.md
> @@ -1,48 +1,114 @@
> [...]
> +maintainer(s). The *Nixpkgs committers* are people who have been given
> +permission to merge.
> +
> +Most contributions are based on and merged into these branches:
> +
> +* `master` is the main branch where all small contributions go
> +* `staging` is branched from master, and mass-rebuilds (changes
> +  affecting over 100 packages) and other large contributions go to this

A qualifier, a word, an adjective, should be used instead of using numbers in the README for the description for branches. This is not a guide for contributors, but an orientation document for new users.

Something like "... mass-rebuilds (changes having a high rebuild cost) and other large ..." would stay relevant whatever the perceived limit for staging is.

It is especially true when one considers that all derivations are not equal. Some derivations amount to "download → extract → copy" and some are heavy compilations! I wouldn't hesitate to send a 1000 trivial rebuild to master, while I would think about sending a 100 heavy builds to staging depending.
