From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 3.1.0 -> 3.1.1
Date: Mon, 04 May 2020 16:31:05 +0000
Message-ID: <86136.c623569035@nixpkgs.nixlore.dev>
In-Reply-To: <86136@nixpkgs.nixlore.dev>
References: <86136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86136#issuecomment-623569035
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason the test wasn't added was because it fails. I've been working off and on to try and fix it up, but the tempfile appears to never get created: `cat: /build/web_configyaz_apca.html: No such file or directory`.

EDIT: That was easy. Just had to look at the docs for `tempfile` -- just needed to add `delete=False` to the `NamedTempFile` function.
