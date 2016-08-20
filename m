From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redshift service tries to run even for DISPLAY-less users
Date: Sat, 20 Aug 2016 03:24:40 +0000
Message-ID: <17858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17858
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Redshift user service apparently tries to run for any logged-in
user, regardless of whether that user has an X11 environment and a
useful `DISPLAY` environment variable, which [it seems to depend on](https://github.com/NixOS/nixpkgs/pull/17746).

I suppose this is fine if I only log in via an X11 display manager,
but when I log in at the kernel console as a user not already logged
in with an X environment running (e.g., to administer the system as
the superuser, or in case X wasn't working), this becomes problematic,
as Redshift tries to start, fails, and keeps trying, spewing error
messages into the journal seemingly until the system is shut down.

I would suggest that the Redshift service be prevented from starting
unless and until it would have access to an X11 environment and a
useful `DISPLAY` variable, which I haven't presently sufficient
knowledge of systemd to effect.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17858
