From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] acme service: letsencrypt cert auto-renewal with simp_le
Date: Sat, 12 Dec 2015 12:14:08 +0000
Message-ID: <11506.c164145178@nixpkgs.nixlore.dev>
In-Reply-To: <11506@nixpkgs.nixlore.dev>
References: <11506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11506#issuecomment-164145178
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Thanks for your patches. I've rebased and updated this PR with those.

Other changes:
- `sudo` was removed and systemd will set the user and the group instead. A little hackery was needed to run the `postRun` hook as root in the `postStop` systemd hook only if the exit code is 0.
- `services.simp_le` was renamed to `security.acme` as suggested by @edolstra & @jgillich.
