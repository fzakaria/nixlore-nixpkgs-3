From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get rid of most @rpath nonsense on Darwin
Date: Fri, 06 Oct 2017 13:36:55 +0000
Message-ID: <30150.c334757011@nixpkgs.nixlore.dev>
In-Reply-To: <30150@nixpkgs.nixlore.dev>
References: <30150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30150#issuecomment-334757011
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What @orivej said, but to answer your "why" question, it's to support relocateable libraries. We often distribute .app "files" that are basically bundles of dependencies in a folder, and in those cases you don't want your dependencies to expect to be in any particular place.

So basically, you can add `@rpath` as a special element to a library's self-reported path (which ends up the thing that anyone depending on that library refers to) and then the loader will search any relevant `rpath` entries in the executable being loaded for that lib. There's also a couple of other special cases like `@executable_path` and `@loader_path`, which refer to the top-level binary being loaded and the specific binary making the reference, respectively.
