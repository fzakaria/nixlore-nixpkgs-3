From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: Disable darwin compilaton
Date: Tue, 14 Jun 2016 02:11:35 +0000
Message-ID: <16204.c225761484@nixpkgs.nixlore.dev>
In-Reply-To: <16204@nixpkgs.nixlore.dev>
References: <16204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16204#issuecomment-225761484
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My rule of thumb is: does this set of source files introduce anything specific to either the Linux kernel or the Darwin kernel? That is, if I'm provided with a working version of each of my build inputs and a valid stdenv is there anything stopping you from building a working version of it? If not, you should use platforms.unix. Otherwise try to make an educated guess. Almost always what works on x86_64 will work on i686. One exception to that would be if you are having to use prebuilt blobs as a source that you know will only work for one architecture.

There's some other issues with compiler mismatches and bad code that for whatever reason breaks for some reason (clang vs gcc) but IMO that's the source's fault and not ours. There's not anything fundamental preventing a good build. It really doesn't hurt to generalize first and then set it more specific later like you're doing here.
