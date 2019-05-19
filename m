From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-table needs gsettings
Date: Sun, 19 May 2019 11:41:12 +0000
Message-ID: <56621.c493749667@nixpkgs.nixlore.dev>
In-Reply-To: <56621@nixpkgs.nixlore.dev>
References: <56621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56621#issuecomment-493749667
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found what appears to be a solution, but it's in some sense weird. Looking at other input methods, they seem to use `IBus.LookupTable.new()` rather than `IBus.LookupTable()`. Replacing the latter with the former on [line 407 of `$out/share/ibus-table/engine/table.py`](https://github.com/mike-fabian/ibus-table/blob/master/engine/table.py#L406) seems to fix the issue. I have no idea, though, why `ibus-table` isn't broken on other platforms.

[Here](https://gist.github.com/laMudri/4712bfe20985c0f3636e21f35911ad2e) is the new package description.
