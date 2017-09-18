From: "01mf02" <01mf02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aspell returns an empty dictionary list
Date: Mon, 18 Sep 2017 08:06:35 +0000
Message-ID: <29492.c330152690@nixpkgs.nixlore.dev>
In-Reply-To: <29492@nixpkgs.nixlore.dev>
References: <29492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29492#issuecomment-330152690
X-GitHub-Login: 01mf02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For other readers: FRidh's commit at https://github.com/NixOS/nixpkgs/commit/20e1833914b0594e53a1e59c8f4ed2d86ac544f6 fixed one aspect -- aspell finding an explicitly requested dictionary. This bug is about aspell not retrieving a list of all available dictionaries.

I already dug into the aspell source code, but it was quite intricate. Relevant parts for directory finding seem to be in `common/config.cpp` as well as in `common/file_data_util.cpp`. The actual list of dictionaries seems to be constructed in `ModuleInfoList::fill` from `common/info.cpp`.

The bug in aspell seems to be that loading *specific* dictionaries loads the correct directory value from ASPELL_CONF (via the function `read_in_settings`), while loading the *list* of dictionaries does not consider ASPELL_CONF. I have created a patch that also reads ASPELL_CONF settings when loading the list of dictionaries. On my quick aspell-test, this builds the dictionary list correctly.

The patched version of aspell is [here](https://github.com/NixOS/nixpkgs/files/1310004/aspell-patched.zip). Unfortunately, I could not test it on my whole system to replace the default aspell, because rebuilding my system on my VM will probably run out of memory.
