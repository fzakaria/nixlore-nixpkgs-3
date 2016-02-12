From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfixtools: init at 0.9
Date: Fri, 12 Feb 2016 10:56:13 +0000
Message-ID: <12760.c183273098@nixpkgs.nixlore.dev>
In-Reply-To: <12760@nixpkgs.nixlore.dev>
References: <12760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12760#issuecomment-183273098
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 Thanks!

Hmm, that's weird. Did you still override the phases while trying this? Please note that if you override a phase, this also disables the execution of the pre & post hooks because they are part of the phase. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L586 and the rest of that file to find out what's really happening under the hood there.

Technically, being a maintainer means that you get an email if the package failed building on hydra. More practically speaking, people can find you to ask/mention you if they have problems with the packaging. It's good practice to care at least a little bit about the packages you're contributing, but it's by no means a requirement.

The package looks good now, so I'll merge. Sorry for the long wait. If you choose to become a maintainer just open another PR to add yourself to `lib/maintainers.nix` and the packages you're interested in.
