From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda 2.6.1 slow at loading primitive modules
Date: Sun, 17 May 2020 11:51:27 +0000
Message-ID: <83864.c629784619@nixpkgs.nixlore.dev>
In-Reply-To: <83864@nixpkgs.nixlore.dev>
References: <83864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83864#issuecomment-629784619
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that this is fixed by @alexarice's rework of our Agda setup #76653! (Which is included in the most recent nixos-unstable.) Can you confirm? :-)

    $ echo module Main where >Main.agda && time agda Main.agda
    Checking Main (/home/iblech/Main.agda).
    real    0m0.132s
    user    0m0.104s
    sys     0m0.028s

Looks reasonable!
