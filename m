From: "guillaumekoenig" <guillaumekoenig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: fix install to work with browser extensions
Date: Wed, 21 Dec 2016 14:11:53 +0000
Message-ID: <21082.c268531805@nixpkgs.nixlore.dev>
In-Reply-To: <21082@nixpkgs.nixlore.dev>
References: <21082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21082#issuecomment-268531805
X-GitHub-Login: guillaumekoenig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the branch following your directions. In the end /usr/bin/lsof is not hardcoded in the binary as I had previously thought. Prefixing the lsof path to the PATH environment variable suffices.

There is a twist however, the main app (Enpass) checks that the helper binary (EnpassHelper) is the one expected. It makes sure it has not been tampered with by computing its sha256 sum (see https://discussion.enpass.io/index.php?/topic/104-solved-enpass-52-browser-extension-doesnt-work-on-archlinux/). It fails in our case since we fix the dynamic linker path, modifying the binary. Using libredirect does the trick : the open call for the helper binary is redirected to a copy that has not been tampered with and the check succeeds. The browser extension is then working correctly.

Interestingly, the execve call is not impacted by the redirection (which is what we want, when executed we want the version with the dynamic linker's path fixed). Only the open call is redirected.
