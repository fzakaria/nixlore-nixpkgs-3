From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IndexDB still broken on Firefox 71
Date: Tue, 07 Jan 2020 13:30:22 +0000
Message-ID: <76899.c571586157@nixpkgs.nixlore.dev>
In-Reply-To: <76899@nixpkgs.nixlore.dev>
References: <76899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76899#issuecomment-571586157
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a solution for the matrix issue that is described here:
https://bugzilla.mozilla.org/show_bug.cgi?id=1601707#c40

The correct patch is supposedly this one: https://phabricator.services.mozilla.com/D56876
The other patches (for newer versions of Firefox) look very similar but were missing one case and thus didn't fix the issue but probably the crash(?).

I am waiting for feedback from @maralorn if that patch works as expected.
