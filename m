From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: PYTHONNOUSERSITE propagates from Python binaries to whatever they run
Date: Thu, 21 Dec 2017 16:55:06 +0000
Message-ID: <32915.c353401333@nixpkgs.nixlore.dev>
In-Reply-To: <32915@nixpkgs.nixlore.dev>
References: <32915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32915#issuecomment-353401333
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason the environment variable is exported is to prevent impurities. The downside of exporting environment variables is that they always propagate all the way down the process tree, unless they are explicitly unset at some point. Using the `-s` argument applies it only to the process executed in the wrapper.

I think we could make this change. Could you test with https://github.com/FRidh/nixpkgs/tree/imp/pythonnousersite.
