From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnum4: disable tests
Date: Tue, 26 Apr 2016 17:28:23 +0000
Message-ID: <14982.c214819634@nixpkgs.nixlore.dev>
In-Reply-To: <14982@nixpkgs.nixlore.dev>
References: <14982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14982#issuecomment-214819634
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we wanted to, we could make the test suite opt-in or opt-out (e.g. providing a `withTests`/`withoutTests` passthru or similar). I tried doing an opt-out approach (opting out while building stdenv) but I still found it running unit tests due to other dependencies which used gnum4 upstream. I'm sure it would be possible either way, but frankly if the tests require sandboxing to work then they should either be patched or disabled IMO.
