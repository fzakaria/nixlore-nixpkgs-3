From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch seems to hang (waiting for a password?)
Date: Mon, 13 Feb 2023 13:42:35 +0000
Message-ID: <23323.c1427963593@nixpkgs.nixlore.dev>
In-Reply-To: <23323@nixpkgs.nixlore.dev>
References: <23323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23323#issuecomment-1427963593
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When asking for password waits indefinitely, it should have a timeout of like 10 minutes.
`nixos-rebuild` should also print "asking for password", so it's easier to debug why it's waiting when no password prompt appear.

And in general, nixos-rebuild might also need _some_ timeout. But it should not be needed ever.
