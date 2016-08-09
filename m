From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly fix nixos-version --hash when building from Git
Date: Tue, 09 Aug 2016 15:10:55 +0000
Message-ID: <17610.c238584606@nixpkgs.nixlore.dev>
In-Reply-To: <17610@nixpkgs.nixlore.dev>
References: <17610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17610#issuecomment-238584606
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs: This doesn't affect channels at all, because they (usually) don't contain `.git` directories. Even if they would contain `.git` directories it doesn't make any difference either, because we'd get the information from the `.git` directory anyway.

Of course with "getting rid" I mean not entirely but just avoid creating them when they aren't needed. If we have a channel tarball, this information is missing, so we need `.git-revision` and `.version-suffix` because Git information isn't available. But creating redundant information in an already existing Git working tree is unnecessary and will just confuse users about why those files suddenly are there, especially because they're really not needed at all and we _already_ check the `.git` dir as well.

And in the end I think it's best to even get rid of `.version-suffix` (as said, in terms of creating it via `nixos-rebuild`) as well.
