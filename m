From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird 24 official binary version
Date: Tue, 08 Apr 2014 12:49:27 +0000
Message-ID: <2168.c39843319@nixpkgs.nixlore.dev>
In-Reply-To: <2168@nixpkgs.nixlore.dev>
References: <2168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2168#issuecomment-39843319
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really the only people who can answer that are the Mozilla folks :-)

Alternatively, to avoid modifying the binaries, you could generate a wrapper script that sets $LD_LIBRARY_PATH and invokes the dynamic linker directly, i.e.

```
LD_LIBRARY_PATH=... ld-linux-x86-64.so.2 /path/to/thunderbird
```
