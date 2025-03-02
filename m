From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromBitbucket: url split in two when there is a space in rev
Date: Sun, 02 Mar 2025 19:40:11 +0000
Message-ID: <29733.c2692874214@nixpkgs.nixlore.dev>
In-Reply-To: <29733@nixpkgs.nixlore.dev>
References: <29733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29733#issuecomment-2692874214
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda: Didn't think that far.

- git stops me from creating branch or tag with spaces, or even a `ref/notes/{,custom}`
- the REST api doesn't accept spaces
- they have sunset mercurial so I can't use that either

A rev with whitespace in it must have been created with mercurial..

I could create a branch named "tag%20with%20spaces" however and that gets us a 404.. And `lib.strings.escapeURL` fixes that..
