From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigbluebutton: init at 2.2.2
Date: Mon, 20 Apr 2020 21:57:32 +0000
Message-ID: <83072.c616832786@nixpkgs.nixlore.dev>
In-Reply-To: <83072@nixpkgs.nixlore.dev>
References: <83072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83072#issuecomment-616832786
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fails to build, as gradle tries to download things from the internet:

The sbt builds of e.g. bbb-common-message are equally scary to me. When I tried, sbt didn't even find itself, and I haven't understood the black magic in [Sbtix](https://gitlab.com/teozkr/Sbtix) so far. **EDIT:** It seems to pin the sbt dependencies, that's good, but it uses a cache in my home directory. This should probably be done in the Nix store.
