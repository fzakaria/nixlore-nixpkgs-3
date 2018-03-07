From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions.system-monitor: fix this package and upgrade to v33
Date: Wed, 07 Mar 2018 21:12:32 +0000
Message-ID: <36410.c371286365@nixpkgs.nixlore.dev>
In-Reply-To: <36410@nixpkgs.nixlore.dev>
References: <36410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36410#issuecomment-371286365
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would be possible to patch the extension files to use [`g_irepository_prepend_search_path`](https://developer.gnome.org/gi/stable/GIRepository.html#g-irepository-prepend-search-path). Something like adding `imports.gi.GIRepository.Repository.prepend_search_path('@GI_TYPELIB_PATH@')` to the top of the `extension.js` file?
