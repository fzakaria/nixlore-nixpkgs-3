From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: enable on python3.8
Date: Sat, 04 Apr 2020 00:51:50 +0000
Message-ID: <84223.c608929100@nixpkgs.nixlore.dev>
In-Reply-To: <84223@nixpkgs.nixlore.dev>
References: <84223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84223#issuecomment-608929100
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel comfortable disabling this test is because I interpret this section of source:

https://github.com/MagicStack/uvloop/blob/0e72f817ebb99cf432f72e9d7478e482c6ca0f3e/tests/test_sockets.py#L197-L200 

as meaning it's supposed to be skipped anyways, and the failing test (asyncio version vs uvloop) seems to be only running the native ``asyncio`` library as a comparison.
