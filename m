From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: include gdb as a propagated input
Date: Sat, 16 Mar 2019 03:52:56 +0000
Message-ID: <57590.c473496227@nixpkgs.nixlore.dev>
In-Reply-To: <57590@nixpkgs.nixlore.dev>
References: <57590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57590#issuecomment-473496227
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you say, some software is designed such that it's hard to make a single patch to override an executable location. For such software, it would be good to send a change upstream so that the executable location can be more easily patched.

Best yet would be to send a change upstream so that the executable location can be passed as an input to the build process, via whatever equivalent to "./configure --some-executable-location=$gdb/bin/gdb" rr has. Then there's no wrapper and no patching, it's just a natural part of the build process.

Ideally, such an option already exists in the rr build process, and we can just use it. Certainly such an option is something that would be useful to anyone compiling rr from source...

But wrapProgram works, and it requires less effort, so it's fine; using it is certainly an improvement over the status quo of getting gdb from the user's PATH.
