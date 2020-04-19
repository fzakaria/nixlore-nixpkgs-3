From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 19 Apr 2020 20:24:48 +0000
Message-ID: <82920.r396058452@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#pullrequestreview-396058452
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There's something with passthru.tests here that's a bit confusing.
```
  passthru.tests = {
    inherit (nixosTests) jitsi-meet;
  };
```

The build command will look like `nix-build -A jitsi-meet.tests.jitsi-meet`.
That's a bit ambiguous as to what the test does, can you give it a unique name in case you have more tests?
