From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix buildbot
Date: Wed, 03 May 2017 19:45:57 +0000
Message-ID: <25460.c299015301@nixpkgs.nixlore.dev>
In-Reply-To: <25460@nixpkgs.nixlore.dev>
References: <25460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25460#issuecomment-299015301
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the `autobahn` related issue, but a new problem follows for `buildbot`. `buildbot` was using during tests internal API from `autobahn`  that changed for the last release (see https://github.com/buildbot/buildbot/commit/e7fc8c8eba903c2aa6d7e6393499e5b9bffc2334).

I am considering the following approaches:

- disable that unique test
- backport that unique commit
- revert the autobahn update (and all other associated updates)

I’ll probably go for the first approach
