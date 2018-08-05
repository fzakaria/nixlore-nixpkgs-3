From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Sun, 05 Aug 2018 09:22:50 +0000
Message-ID: <44439.c410507126@nixpkgs.nixlore.dev>
In-Reply-To: <44439@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-410507126
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think all the points that were requiring fixing are now fixed :)

@Profpatsch I have re-used the pre-existing `timeout` meta value for test timeouts, and put `needsVMSupport` in `meta` (from the idea that it may be useful for non-test derivations too). That said, the way I used of enforcing these two attributes are present in test derivations is currently pretty ugly… but until your `types-simple` gets merged I'm not sure it's possible to do much better :/
