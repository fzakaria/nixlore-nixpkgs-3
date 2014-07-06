From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read-only etc
Date: Sun, 06 Jul 2014 06:43:12 +0000
Message-ID: <3192.c48104425@nixpkgs.nixlore.dev>
In-Reply-To: <3192@nixpkgs.nixlore.dev>
References: <3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3192#issuecomment-48104425
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Volatile files can be symlinks to /run.
The only exception is sudoers which has to be a real file, but it is not
volatile 😊

To follow the sidetrack, I would love it if all files used to derive the
system were also in the store,  perhaps rewritten in some canonical form.
That way a system derivation is completely self-contained and imperative
changes to the configuration become possible.
