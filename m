From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Sun, 30 Oct 2016 13:12:13 +0000
Message-ID: <15931.c257150181@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-257150181
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching binaries is more risky, as there might be some other legitimate references.

I see no direct likely circumstances ATM. `nix-shell` hopefully does source setup hooks. But many things are possible, e.g. for indirect dependencies... where a library might add `-I${boost}` to the `*.pc` file or similar mechanism but we didn't have boost in `propagatedBuildInputs`.

_(Some contributors actually prefer to export library dependencies only in `.pc` instead of fully propagating them, because that would allow other packages detect them even if they weren't explicitly specified.)_
