From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Wed, 31 Jul 2019 22:05:43 +0000
Message-ID: <60732.c517039957@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-517039957
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should avoid static ID assignments except for services with data likely to be shared over network filesystems.  BTW I have some vague recollection that the UID range 500-999 was intended for manual user assignments. (So neither `useradd` or system accounts would use that space.) My user account on my desktop NixOS machine was uid 500 until recently...
