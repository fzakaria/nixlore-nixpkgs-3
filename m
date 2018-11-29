From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS: ranlib timestamp resolution bugs break parallel builds?
Date: Thu, 29 Nov 2018 10:53:27 +0000
Message-ID: <51221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51221
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continues #51093 .

Background: on macOS, parallel builds of postgres would try to build `libpgtypes.a` multiple times, trip over each other and error out.

On the postgres mailing list, [Tom Lane figured out that](https://www.postgresql.org/message-id/28417.1543458718%40sss.pgh.pa.us):

* APFS has sub-second timestamp resolution
* GNU Make can use sub-second timestamps if the filesystem supports them
* `ranlib` truncates timestamps to the nearest second
  - Thomas Munro [identifies a possible cause](https://www.postgresql.org/message-id/CAEepm%3D3wHjf9ZfekMq5x0qs_r1XBd0YXTrhoZMbmDx-xE8NXwA%40mail.gmail.com)
* Therefore, the `.a` file appears to be built before the `.o` files that comprise it
* Therefore, multiple builds of `libpgtypes.a` are kicked off, trip over each other and error out.

GNU Make has a special target, [`.LOW_RESOLUTION_TIME`](https://www.gnu.org/software/make/manual/html_node/Special-Targets.html), that can be used in this situation.

I won't have time to dig much further on this, but thought I'd log the issue for completeness. Ping @delroth , who wasn't thrilled at the blunt hammer of disabling parallel builds.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51221
