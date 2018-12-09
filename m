From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monero compiled without hidapi breaks ledger nano s connection
Date: Sun, 09 Dec 2018 10:13:29 +0000
Message-ID: <51726.c445525118@nixpkgs.nixlore.dev>
In-Reply-To: <51726@nixpkgs.nixlore.dev>
References: <51726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51726#issuecomment-445525118
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how this works because I don't have one to test with. monero-gui is built with hidapi already, does monero (the daemon) has to be compiled against it too?

Anyway, the method you are using to get the latest package is not right. You are only overriding the source attribute so any change to the dependencies or build instruction between your version and the latest could potentially cause it to produce a broken package or fail to build entirely.
You should instead set up the unstable channel

    nix-channel --add https://nixos.org/channels/nixos-unstable unstable

then install the package like
```nix
let
  unstable = import <unstable> { };
in
stdenv.mkDerivation {
  name = "monero-environment";
  buildInputs = [ unstable.monero ];
}

```
