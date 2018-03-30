From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm packages and toolchain currently broken
Date: Fri, 30 Mar 2018 14:27:09 +0000
Message-ID: <38023.c377535632@nixpkgs.nixlore.dev>
In-Reply-To: <38023@nixpkgs.nixlore.dev>
References: <38023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38023#issuecomment-377535632
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW it seems `concurrent-output` gets pulled in as a transitive dependency of `either`'s test suite, with `either` being a dependency of `elm-interface-to-json`. As is `elm-interface-to-json` needs an older version of `either` - what I didn't realise initially is that the older version doesn't have a test suite at all so the dependency could be dropped.

Another option would be patching `elm-interface-to-json` which uses deprecated and now removed `EitherT`. Converting that usage to `ExceptT` would allow dropping `either` dependency entirely.
