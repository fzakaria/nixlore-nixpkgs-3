From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] conveyorbelt: init and replace devmode
Date: Mon, 28 Dec 2026 15:10:51 +0000
Message-ID: <597489.c8154685432@nixpkgs.nixlore.dev>
In-Reply-To: <597489@nixpkgs.nixlore.dev>
References: <597489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597489#issuecomment-8154685432
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228151051.wZzKtFzKBiOb7SR4Zg-ltkbuABHH-RGqMV1L6BNVOa0@z>

| | devmode | conveyorbelt |
|--|--|--|
| components | bash, watchexec, live-server and parallel | Rust; primary deps: tokio, static-web-server, chromiumoxide, notify |
| tests | none | 40 integration tests |
| reload trigger | any serve dir file change (non-atomic) | build command success (atomic) |
| browser control via | JS injection (less reliable) | Chrome DevTools Protocol |
| browser launch | xdg-open probably | chromiumoxide's detection logic |
| supported browsers | any | any (only chromium-based auto-reload) |
| platforms | linux ++ 🤷🏼‍♂️ | linux ++ darwin |
| logs | rudimentary | comprehensive, customizable |
| error handling | 🤷🏼 | rudimentary |
| interface | purpose-built using `callPackage` | CLI with `--help` |
| source location | nixpkgs | its own repo |
