From: "marvin2k" <marvin2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: New package
Date: Mon, 09 Jan 2017 15:55:43 +0000
Message-ID: <19020.c271321773@nixpkgs.nixlore.dev>
In-Reply-To: <19020@nixpkgs.nixlore.dev>
References: <19020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19020#issuecomment-271321773
X-GitHub-Login: marvin2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper-script for clang-tidy does not set the `-system` and `-idirafter` compiler flags, which libtooling will need to locate the local system headers (like `iostream`). I found a working combination after looking into the clang wrapper-script and the `libc-flags.sh`, but I'm not sure what the full and generic set of flags is.

Any plans to add a sensible wrapper script for tools like clang-tidy?

Additionally I'm having trouble to have clang-tidy load flags from the compile_commands.json. I can see open/read from the file using strace, but the flags are not applied. Am not sure what is going wrong here...
