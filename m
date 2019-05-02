From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Thu, 02 May 2019 09:19:59 +0000
Message-ID: <60732.c488606670@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-488606670
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not checking when ``uid`` is ``null`` causes this problem:

* add user1 with ``uid=null``
* rebuild the system
* add user2 with ``uid`` set to the UID of user1
* rebuild the system
* you now have conflicting UIDs

Is there a particular difficulty with checking for uniqueness in the contents of the  ``/etc/passwd`` and ``/etc/group`` files that eventually get generated? It seems to me that this is the right place to do it, since there are no more corner cases with e.g. ``uid=null``.
