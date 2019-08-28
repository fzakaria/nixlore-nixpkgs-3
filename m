From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: expose cc-wrapper script
Date: Wed, 28 Aug 2019 08:47:37 +0000
Message-ID: <65813.c525646920@nixpkgs.nixlore.dev>
In-Reply-To: <65813@nixpkgs.nixlore.dev>
References: <65813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65813#issuecomment-525646920
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the main one of `CC`? `named_cc` is set to that. You might want to make a staging one where `[ "gcc" "clang" "g++" "clang++" ]` is the default or something. OTOH you might want to distinguish between ones that are optionally there and ones that are mandatorily there.

In my case, there are two binaries, `compute` and `compute++` (`compute` is a symlink to `compute++`). They are modified builds of clang. If I understand correctly, `named_cc` would be `compute` and `named_cxx` would be `compute++`?

In the approach this PR currently takes, the existing gcc and clang wrapping still takes place as normal, but extra `wrap` invocations are added for each name in `extraCCs`.

Locally, I have the alternate approach, proposed by @veprbl, also working, which uses `extraBuildCommands` to call `wrap` twice and set `named_cc` and `named_cxx` - but in order to do this, it modifies cc-wrapper to expose `./cc-wrapper.sh` as `$wrapper`.

If either of these approaches are suitable, I can update this PR with them. If you'd prefer I attempt to modify cc-wrapper in some other way to achieve this, then I'm happy to do that also - I'm not quite sure I understand what you're suggesting in the quoted reply.
