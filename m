From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Tue, 13 Aug 2019 00:05:45 +0000
Message-ID: <59427.c520639395@nixpkgs.nixlore.dev>
In-Reply-To: <59427@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#issuecomment-520639395
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace Why `libplist`? It's already a propagaged dep of `libimobiledevice`, and I think the idevicerestore deps just copy-pasted libimobiledevice's deps, see https://github.com/NixOS/nixpkgs/pull/59427/files#diff-eccc4194ea3da17c4d5624f20fe9dbe2R31

Clarified via IRC:

> worldofpeace> nh2: yeah I'm seeing libimobiledevices's .pc file has `Requries: libplist` so it should be propagated. though unfortunely we're propagating things in `Requires.private` also.
