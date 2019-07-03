From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] gnupg: change default keyserver to non-SKS
Date: Wed, 03 Jul 2019 20:15:04 +0000
Message-ID: <63964.c508239513@nixpkgs.nixlore.dev>
In-Reply-To: <63964@nixpkgs.nixlore.dev>
References: <63964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63964#issuecomment-508239513
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Encouraging people to create custom configuration files that will linger long after they have forgotten about the problem doesn't seem like a great idea. I don't understand NixOS' "attribute names" so i can't comment on that part.

@dkg: in this context it means creating a separate GnuPG package with this fix.

> There are definitely more than 3 keys currently flooded (i know of 6 currently) and it is trivial for anyone to flood all of them.

Can confirm: my key has also been flooded (likely because of my involvement in SKS issues similar to this one). I don't use it for email (I have a separate Autocrypt key for that), but if anyone tries to fetch it, say to check any of my commit signatures in this repo, their GnuPG install will be broken (and recovery time will depend on how much my key has been flooded: I don't know the exact size).

---

- I want to reiterate what @dkg touched upon: there is nothing stopping someone poisoning every single popular key in this manner, which will break GnuPG install of anyone relying on human usage @Ekleog mentioned. It would be wrong to expect no one will do just that.
- If any public facing services use GnuPG and fetch arbitrary keys from SKS (for example, user's keys), this will be a major exploitable DoS vulnerability for them.
- There are other (albeit related) issues/attack vectors that may make SKS inoperable; see [Bitbucket issues](https://bitbucket.org/skskeyserver/sks-keyserver/issues) 57 (partly fixed on the client for some types of OpenPGP packets, but still exploitable), 60, 61, 63. `import-clean` or even `self-sigs-only` won't help with any of these.
