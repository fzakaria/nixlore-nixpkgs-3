From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monero compiled without hidapi breaks ledger nano s connection
Date: Sun, 09 Dec 2018 13:23:32 +0000
Message-ID: <51726.c445538045@nixpkgs.nixlore.dev>
In-Reply-To: <51726@nixpkgs.nixlore.dev>
References: <51726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51726#issuecomment-445538045
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, so the final solution i tried was this (more instructions in the linked comment):

`nix-shell --pure -p cmake -p hidapi -p git -p gcc -p pkgconfig -p boost -p openssl -p zeromq -p cppzmq -p unbound -p libsodium`

after cloning monero, then running `make`

i don't understand why that is bad or how it relates to what you're saying about source and dependencies?

i also tried sticking `monero` and `monero-gui` in `configuration.nix` on unstable channel:

```
sudo nix-channel --add https://nixos.org/channels/nixos-unstable
sudo nix-channel --add https://nixos.org/channels/nixpkgs-unstable
sudo nix-channel --update
sudo nixos-rebuild switch --upgrade
monerod --detach
monero-wallet-cli --generate-from-device test
monero-wallet-gui
```

it all still fails, the only way i've got it working was to drop into a nix shell as ^^ and build it direct from the monero repo
