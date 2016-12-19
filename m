From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq package questions
Date: Mon, 19 Dec 2016 17:34:39 +0000
Message-ID: <14829.c268026799@nixpkgs.nixlore.dev>
In-Reply-To: <14829@nixpkgs.nixlore.dev>
References: <14829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14829#issuecomment-268026799
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Zimmi48, most libraries (especially `mathcomp` and `ssreflect`) do not have 8.6 compatible versions yet, so switching the default would mean a newer Coq with no libraries.  I think we should wait until at least the most commonly used libraries catch up, and then we can switch.

Removing `coq_HEAD` is fine with me.  I can always build that as a local expression anyway, so I'm fine if it's not part of what we offer.
