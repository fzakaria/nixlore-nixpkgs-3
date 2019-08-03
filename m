From: "McDutchie" <McDutchie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: _CS_PATH aka $(getconf PATH) should end in default profile directory
Date: Sat, 03 Aug 2019 22:26:03 +0000
Message-ID: <65512.c517958690@nixpkgs.nixlore.dev>
In-Reply-To: <65512@nixpkgs.nixlore.dev>
References: <65512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65512#issuecomment-517958690
X-GitHub-Login: McDutchie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS doesn't but other systems might, so it is still necessary. For instance, you may want to use binaries built in Nixpkgs on a distro that's not NixOS.

The default path is normally obtained using a function call, `confstr(_CS_PATH)`, so a binary will use the value from the glibc that it is currently linked with.

Some binaries may choose to hardcode this path at the configuration stage, but then they probably hardcode a lot of other system-specific values as well, so would have to be recompiled for a different distro anyway.
