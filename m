From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haskell: Correct dependencies for hzk and haskakafka libraries
Date: Tue, 03 Feb 2015 21:48:20 +0000
Message-ID: <6123.c72742140@nixpkgs.nixlore.dev>
In-Reply-To: <6123@nixpkgs.nixlore.dev>
References: <6123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6123#issuecomment-72742140
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I think about it, you are right: there's no good solution other than editing the `hackage-packages.nix` file. You need the `= null` overrides gone to make your packages build.

I guess, one could run `hackage2nix` to re-generate the file from scratch. The downside is that this would probably introduce some package updates as a side-effect that you don't want.

Interesting problem ... there's no good alternative to manually editing the file. The danger I see with the manual edits is that the re-generation process may come up with some output that isn't what you expected, and then the builds might be broken without you noticing.
