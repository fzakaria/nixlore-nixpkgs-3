From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octoprint: 1.3.12 -> 1.4.0, use python3
Date: Sun, 03 May 2020 10:01:31 +0000
Message-ID: <82392.c623084989@nixpkgs.nixlore.dev>
In-Reply-To: <82392@nixpkgs.nixlore.dev>
References: <82392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82392#issuecomment-623084989
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reverted @FRidh's commit that adds `python` as a passthru attribute.  There are lots of packages with an output called `python` that this change presumably affects.  This should go in a different PR.

For now, I've just set `passthru.python` in octoprint and this seems to work.
