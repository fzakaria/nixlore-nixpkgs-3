From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Mon, 19 Dec 2016 22:29:42 +0000
Message-ID: <2281.c268097503@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-268097503
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've experimented with patching `gzip -9 -> gzip -9n`, but it doesn't seem to matter (to `nix-build --check`, anyway). Could this be because we now fix timestamps after unpacking sources? Or are there still reasons for doing it, even with `SOURCE_DATE_EPOCH`?
