From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IndexDB still broken on Firefox 71
Date: Sat, 04 Jan 2020 01:19:49 +0000
Message-ID: <76899.c570744189@nixpkgs.nixlore.dev>
In-Reply-To: <76899@nixpkgs.nixlore.dev>
References: <76899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76899#issuecomment-570744189
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related bugzilla entry: https://bugzilla.mozilla.org/show_bug.cgi?id=1601707
Fedora bugfix: https://src.fedoraproject.org/rpms/firefox/c/0f0618f13f764427bd55921e8a3cb7469984391b?branch=master
Debian bugfix: https://salsa.debian.org/mozilla-team/firefox/commit/e888ce1578d68116949782035f8149cdbc5e832c

Upstream fix: https://phabricator.services.mozilla.com/D56873


Looking at the comments in the linked reports Fedora and Debian fixed it. The changes they applied are somewhat similar to what @fpletz came up with. The upstream patch looks much better.

@dali99 @maralorn: are either of you able to test the above linked upstream patch on 19.09? I do not have any use-case that requries that triggers said bugs :/


We should probably come up with a test case for this and add it to our test suite.

FFX72 was just branched off so that is what I'll work on during the weekend. Supposedly it already has the fix linked above.
