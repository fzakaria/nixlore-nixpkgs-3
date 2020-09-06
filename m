From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux depends on utillinux
Date: Sun, 06 Sep 2020 13:29:07 +0000
Message-ID: <65363.c687789909@nixpkgs.nixlore.dev>
In-Reply-To: <65363@nixpkgs.nixlore.dev>
References: <65363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65363#issuecomment-687789909
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica Thanks for the highlight - I wasn't aware of this issue.

https://github.com/NixOS/nixpkgs/pull/86208 stated:

> With this change, the linux kernel (of which i don't fully understand
why it would depend on util-linux in the first place, but this was added in
https://github.com/NixOS/nixpkgs/pull/32137/files without too much
explanation) depends on the minimal version of util-linux too.

Looking at https://github.com/NixOS/nixpkgs/pull/32137/files#diff-aee78996e4a0d3c9af109b3dd4ae9ff7R245, `utillinux` (or now `utillinuxMinimal`) is only added for certain versions (>=4.15).

I assume we need to check for which version of the linux kernel it is required, and update the condition accordingly, so it's only included where it's needed.

Would you mind opening a PR updating the condition to do that, and see if you can still build all the `linux_` attributes in nixpkgs?
