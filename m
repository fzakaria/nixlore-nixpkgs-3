From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamspeak6-client: 6.0.0-beta5.2 -> 6.0.0-beta5.3, fetch from Internet Archive
Date: Tue, 15 Dec 2026 15:46:14 +0000
Message-ID: <601375.c7740694959@nixpkgs.nixlore.dev>
In-Reply-To: <601375@nixpkgs.nixlore.dev>
References: <601375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601375#issuecomment-7740694959
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add an update script?
> [`soloist`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/so/soloist/update.sh)
> has one that takes a snapshot from archive.org.

I got an initial version of the script now. Would appreciate feedback.

Currently, it first checks whether the latest teamspeak tarball is
already available on the IA. If yes, it just takes that. If not, it
tries to submit the tarball to the internet archive (heavily inspired by
soloist, thanks for the hint @gepbird) and then fetches the newly
updated snapshot.

In the second case, where it uploads the tarball, the IA might redirect
to an existing archive if one was just uploaded instead of letting us
submit the same url again. This is unlikely, because the script checks
right before if one was available, but the API seems to lack behind a
bit, so it's not impossible.

Meaning, if someone were to submit the same tarball to the IA right
before the script runs, the url it would end up passing to fetchurl
could be pointing to a snapshot (of the same upstream url) someone else
uploaded.

I couldn't come up with a reason when this would be a problem though and
the soloist update script behaves the same AFAIK.

You can test the first case by resetting the version string to a prior
version. The second case (uploading) is harder to test since I already
submitted the current tarball to the IA manually. However, I _did_ still
test this by temporarily hard coding simple urls in place of
`$download_url` that haven't been submitted to the IA before and it
worked as expected.
