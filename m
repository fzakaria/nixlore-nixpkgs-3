From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add primus and extend bumblebee to support 32bit/64bit multilib
Date: Tue, 25 Nov 2014 04:23:20 +0000
Message-ID: <5121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5121
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using primusrun will work as expected in a multilib environment. Even if the initial program
executes a another program of the alternate architecture. Assuming the program does not modify
LD_LIBRARY_PATH inappropriately.

This does not update virtualgl for seemless multilib. I was unable to get a mixed 64/32 bit
environment to work with VirtualGL. The mechanism VirtualGL uses to inject the forwarding GL library
fails if both 32bit and 64 bit libraries were in the environment.Though, curiously, that's what is done on other OSs. Instead the bumblebee package
creates a optirun32 executable that can be used to run a 32bit executable with optimus on a 64 bit
host. This is not created if the host is 32bit.

For my usage the primusrun executable works as expected regardless of
32bit/64bit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5121
base-commit: bcfe7b2200af1eff797dfc9868e424c9d906ea23
