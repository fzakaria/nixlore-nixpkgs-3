From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chrootenv: resolve #32802, #32876, #32877, #32878
Date: Thu, 21 Dec 2017 03:50:46 +0000
Message-ID: <32899.c353251477@nixpkgs.nixlore.dev>
In-Reply-To: <32899@nixpkgs.nixlore.dev>
References: <32899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32899#issuecomment-353251477
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92, @dezgeg: again, thanks for the review. I've fixed most of the problems that you told me about in https://github.com/NixOS/nixpkgs/pull/32899/commits/08156be327054bf17bd746b26d56f08f926d1413 (see commit log) except where I explicitly disagree:

* I agree that it's preferable to free memory after it has been used but I don't think that memory (or any other resource) should be explicitly handled before exit. Kernel mostly does that for us.
* I disagree with @Mic92 in https://github.com/NixOS/nixpkgs/pull/32899#discussion_r158158993: I believe that function name is more informative and better for error reports. However, I've implemented argument logging. Also, now user-targeted messages are printed via `fputs` and not `errorf`, i.e. without source filename, line and `strerror`, and on a separate line. Before:
  ```
  $ ./chrootenv ls
  chrootenv.c:100: unshare: run `sudo sysctl -w kernel.unprivileged_userns_clone=1`: operation not permitted
  ```
  After:
  ```
  $ ./chrootenv ls
  Run: sudo sysctl -w kernel.unprivileged_userns_clone=1
  chrootenv.c:100: unshare: operation not permitted
  ```
* `clang-format` might have its quirks, but it's a standard way to indent C code. It might handle one line out of 250 rather badly, but on average, it indents code way better than most people do / have time for.
