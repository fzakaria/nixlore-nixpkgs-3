From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Sat, 18 Apr 2020 11:17:01 +0000
Message-ID: <83474.c615843887@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-615843887
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @aanderse on https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-614844730.

TBH, the ACME module has received quite some last minute fixes to unbreak some bugs in 20.03, we still haven't ruled out all the issues mentioned in #84633.

IMHO, we should do the clean up and refactoring needed in the test and module (carefully backporting if possible - I don't see we couldn't do that at least for the tests) - and then carefully start introducing more features making use of the cleaner interface.

Even though I find `acme-dns` very appealing and am looking forward to use it in the future, I'm afraid of introducing more breakages by accident, and we should really let the dust settle a bit and collect feedback by using it in unstable, instead of rushing to backport things into 20.03.

If people want to test out new stuff, NixOS unstable usually is the place where these things should mature.
