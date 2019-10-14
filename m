From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: discover extension packs at runtime
Date: Mon, 14 Oct 2019 19:56:18 +0000
Message-ID: <71127.c541887199@nixpkgs.nixlore.dev>
In-Reply-To: <71127@nixpkgs.nixlore.dev>
References: <71127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71127#issuecomment-541887199
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest to solve this using a wrapper in one of the following ways:
- Make a trivial wrapper that sets VBOX_EXTPACK_DIR and exec's the real binary. This wrapper is itself wrapped by the setuid wrapper. It must be written in C, not bash, as bash refuses to run setuid.
- Extend the capabilities of the setuid wrapper system to allow the wrapper to set environment variables.
