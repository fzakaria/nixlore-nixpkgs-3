From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-journal-gatewayd: add systemd-journal group
Date: Sun, 28 Dec 2014 19:02:50 +0000
Message-ID: <5486.c68215985@nixpkgs.nixlore.dev>
In-Reply-To: <5486@nixpkgs.nixlore.dev>
References: <5486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5486#issuecomment-68215985
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not? A "-1" is just a vote. (I didn't close the PR.) There are many ways to get something working, and some ways are better/worse than others. I'm just expressing my opinion.

If systemd is incompletely packaged on nixos (lacking tmpfiles.d config), adding another (non-standard) config doesn't seem like a right way to go (in the long run). I'd rather see systemd handle this the way it was designed to. And that will fix permissions for newly created files too, so we don't have to rely on the activation script to fixup permissions on files that journald creates at runtime.
