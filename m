From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: wrapped python packages don't propagate their PYTHONPATH
Date: Mon, 13 Mar 2017 11:20:19 +0000
Message-ID: <23676.c286080257@nixpkgs.nixlore.dev>
In-Reply-To: <23676@nixpkgs.nixlore.dev>
References: <23676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23676#issuecomment-286080257
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I like your partial analysis of the problem space. One way to make progress on this is to write down all the use cases (and not some subset, however appealing that is for people who have a problem that needs to be fixed "now") and only after there is agreement on that, generate candidate solutions for those, and then finally implement one of those. 

One output of the use cases phase would be end-user documentation specifying what is possible. There should also be integration tests showing that these actually work (and linked from the documentation).

Doing it in the above way would make sure that at some point the Python integration is actually completed, as opposed to merely improved.

I am not against incremental temporary hacks which do not destroy the possibility of another proper design later, but it should not introduce distributed assumptions, which a good design wouldn't have.
