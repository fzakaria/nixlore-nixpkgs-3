From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services: Switch to Type=exec wherever possible with systemd 240
Date: Mon, 03 Dec 2018 09:27:37 +0000
Message-ID: <51332.c443643644@nixpkgs.nixlore.dev>
In-Reply-To: <51332@nixpkgs.nixlore.dev>
References: <51332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51332#issuecomment-443643644
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why doesn't it seem useful? In this talk Lennart explains well what kind of edge cases are handled well in `exec` but not in `simple` https://media.ccc.de/v/ASG2018-230-systemd_in_2018#t=491

Bugs like: "the binary is absent, but the service is still reported successfully started" are caught with exec but not with simple. And those kind of bugs are bugs we ran in before. (For example, someone makes a typo in a binary name, but all the NixOS tests pass anyway because the service successfully started)

A service being generated from nix and the service's type seem like two totally orthogonal things to me. We have services of many types in Nix. From simple, oneshot, and forking.

Simple has buggy semantics but because people now might depend on the buggy semantics, systemd will introduce a new type `exec` which fixes these issues while keeping the old `simple` type as well for backwards compatibility. Exec will become the default in some later release. Switching now already seems like a good investment.
