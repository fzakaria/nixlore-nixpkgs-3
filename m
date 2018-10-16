From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Hide useless errors when waiting for zpool to be ready
Date: Tue, 16 Oct 2018 09:56:47 +0000
Message-ID: <48546.c430176880@nixpkgs.nixlore.dev>
In-Reply-To: <48546@nixpkgs.nixlore.dev>
References: <48546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48546#issuecomment-430176880
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we maybe set this up so that it only filters that exact message out?

I tried to figure out how to do this, but I am not nearly enough of a shell magician :sweat_smile: As I understand it, we're running in `ash` in stage-1, so we can't do any fancy Bash process substitution.  I guess we could try ... writing to a temp file?  Or something with FIFOs?  Suggestions appreciated!
