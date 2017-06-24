From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Sat, 24 Jun 2017 18:26:03 +0000
Message-ID: <24844.c310856386@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-310856386
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exploring the idea of doing this by modifying ld-wrapper [in this branch](https://github.com/dtzWill/nixpkgs/tree/experimental/abspath-linking).

YMMV, let's see if this gets an absolute-path-linked gcc :).

I'd feel better if we had a fixup phase regardless, to either catch and abort if things aren't absolute or to handle cases missed for whatever reason.

Currently I'm handling `libc.so`-style things by preserving the "-L" flags so that the libraries it mentions (`libc.so.6`, `libc_nonshared.a`, and the dynamic linker) are successfully resolved.  This could be cleaned up by the fixup phase?

Or maybe just doing it all in the fixup phase would be simpler? (Especially if a fixup phase is used anyway...?)

Update: branch currently gets mostly through gcc, but dies when it attempts to link against a shared object when `-static` is given.  I'm not sure how "worth" it is to re-implement the library search behavior like this, or if there are likely other flags that cause problems.

Solving this with a fixup has the appeal of being straightforward to implement, and as @vcunat mentioned would work on pre-compiled binaries as well.
