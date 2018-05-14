From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapPython breaks python programs that uses parantheses around future imports
Date: Mon, 14 May 2018 16:34:09 +0000
Message-ID: <40427.c388880913@nixpkgs.nixlore.dev>
In-Reply-To: <40427@nixpkgs.nixlore.dev>
References: <40427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40427#issuecomment-388880913
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of having a shell script wrapper we would then have a Python wrapper. We could move files similar as to `makeWrapper`, that is `py.test` would exec `.py.test-wrapped`.

Yes, this works fine, but we should aim at getting rid of wrappers. We've been investigating also some other ways with wrappers, but the recurring issue is nested wrappers. At the same time I think this might actually be the easiest and most robust solution. 

@abbradar what do you think?
