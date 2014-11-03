From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost 1.55: Add Boost.MPI (optional)
Date: Mon, 03 Nov 2014 23:23:16 +0000
Message-ID: <4800.c61568138@nixpkgs.nixlore.dev>
In-Reply-To: <4800@nixpkgs.nixlore.dev>
References: <4800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4800#issuecomment-61568138
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington Thanks for the input.

> I think the new preference for enablement of dependencies is to simply check whether they are null or not.

That's good to know. It's certainly simpler.

> Also, what's the reason for disabling command output and then re-enabling it after you output the configuration line?

It actually does the opposite: `set -x` enables, and `set +x` disables command output. However, in this case all we get is a fairly unspectacular `cat`. So, I went ahead and removed these two settings all-together.

Now it looks like [this](https://github.com/aherrmann/nixpkgs/blob/96dd1694f30d0bb812252caae21e4decec9289c7/pkgs/development/libraries/boost/generic.nix).
