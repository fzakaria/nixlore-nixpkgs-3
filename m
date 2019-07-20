From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator no longer sets LD_PRELOAD. How can it now be disabled for specific commands?
Date: Sat, 20 Jul 2019 00:36:50 +0000
Message-ID: <65000.c513419153@nixpkgs.nixlore.dev>
In-Reply-To: <65000@nixpkgs.nixlore.dev>
References: <65000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65000#issuecomment-513419153
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that at least with Scudo you have the option of disabling parts of the hardening via environment variables, e.g. `SCUDO_OPTIONS="DeleteSizeMismatch=0"`. This does not directly answer your question but might provide what you need to get more troublesome apps running.

(e.g. I discovered yesterday that ffmpeg is broken by design and mixes memalign/realloc because "it works on all the systems we've tested". https://trac.ffmpeg.org/ticket/6403 . Everything using libsigc++ is also buggy.)
