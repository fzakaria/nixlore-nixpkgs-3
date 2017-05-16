From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNUnet lacking Conversation support
Date: Tue, 16 May 2017 14:35:56 +0000
Message-ID: <25829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25829
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GNUnet is currently being built without [Conversation](https://gnunet.org/first-steps-using-gnunet-conversation) support, due to lack of dependencies.

### Steps to reproduce

1. Clone down nixpkgs & cd into it
1. `nix-shell -A gnunet`
1. `unpackPhase`
1. `cd gnunet-0.10.1`
1. `configurePhase`

Then read `config.log` and you'll find these lines
```
configure:31534: NOTICE: libpulse(audio) not found, conversation will not be built.
configure:31539: NOTICE: libopus not found, conversation will not be built.
configure:31544: NOTICE: GStreamer not found, conversation will not be built.
```

## Technical details

The above steps were tested on 3d79d8c28b3ff0326f14257fd431df4b0c10bb5b.

* System: NixOS: `17.03.899.c87abfae79 (Gorilla)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25829
