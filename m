From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.pycassa: init at 1.11.2
Date: Wed, 15 Mar 2017 15:27:35 +0000
Message-ID: <23920.c286778043@nixpkgs.nixlore.dev>
In-Reply-To: <23920@nixpkgs.nixlore.dev>
References: <23920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23920#issuecomment-286778043
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh I moved it to a dedicated file. Is this now an official convention? Is there a document that mentions this convention?

Its noted in the latest version of the Nixpkgs manual.

> Regarding tests, no test is run. They require a cassandra server up and running (https://github.com/pycassa/pycassa/tree/master/tests).

Okay, then disable the `checkPhase` by passing `doCheck = false;` and include a comment with the reason (see also the docs for this).
