From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Do not verify SSL peer when fetching sources
Date: Wed, 31 May 2017 14:30:43 +0000
Message-ID: <26273.c305204669@nixpkgs.nixlore.dev>
In-Reply-To: <26273@nixpkgs.nixlore.dev>
References: <26273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26273#issuecomment-305204669
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Can you please submit a negative review so that it is clearly visible?

An opposite option would be to _modify `fetchurl`_ and all the other `fetch*` functions to make sure they are forcing TLS verification. The question then is which bundle of root certificates do we want to use when fetching? These have to be system-independent, otherwise this would be an impurity (admittedly a minor one). And we will have to make sure that path to the bundle does not get stored in the binaries. See also #8247.
