From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Access system level option from profile level overlays
Date: Thu, 29 Aug 2019 02:09:51 +0000
Message-ID: <67636.c525991515@nixpkgs.nixlore.dev>
In-Reply-To: <67636@nixpkgs.nixlore.dev>
References: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636#issuecomment-525991515
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably a bad idea for some reason or other, but you could try importing/accessing `<nixos-config>`. One of the problems here is that the system configuration could for example contain secrets, so there's no guarantee it should be importable.

Also of note, is that overlays and modules seem to interact badly in some cases, leading to infinite recursion. Can't really elaborate because my keyboard sucks right now.

There should be some sane way to make some variation of this work but I can't think of anything...

I'm looking forward to a decent solution to this with interest.
