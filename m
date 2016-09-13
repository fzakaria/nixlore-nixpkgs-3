From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Tue, 13 Sep 2016 19:40:17 +0000
Message-ID: <18209.c246799319@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-246799319
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @vcunat from my previous job where we had a lot of timing issues with end-to-end tests: 

every client->sleep(number of seconds) needs to go and be replaced with:
- wait for the next state where it is safe to continue by continually polling for "is X done yet?"
- then take the next step in the test.

Sadly, we have a lot of tests in nixos/tests that just sleep(5) and hope for the best.
