From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: createHome does not set permissions
Date: Sun, 25 Apr 2021 15:25:55 +0000
Message-ID: <23619.c826342298@nixpkgs.nixlore.dev>
In-Reply-To: <23619@nixpkgs.nixlore.dev>
References: <23619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23619#issuecomment-826342298
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still doesn't fully work as I would expect with nested directories.

For instance, if I set the home path to `/foo/bar` and neither of those directories exists, `/foo/bar` will be created with the correct ownership but `/foo` will belong to `root:root`. And since the execute permission on `/foo` is only set for the owner, the respective user can't even `cd` into their own home directory!
