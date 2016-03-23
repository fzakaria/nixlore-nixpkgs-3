From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Use fix and extend function for all-packages.nix
Date: Wed, 23 Mar 2016 22:06:26 +0000
Message-ID: <14000.c200563195@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000#issuecomment-200563195
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I cannot explain from where the difference of evaluation is coming from, but now I tempted to not fix it at all.

The reason why I will not fix it is because now, if we write the same expression in `config.nix`, as we were to write it in `all-packages.nix`, then we would get the same hashes.  Which was not the case before.

I think this is a non-neglectable addition for landing this fix-extend approach.
I am just sad I cannot explain why the old version is using `fetchurlBoot` sooner than expected.
