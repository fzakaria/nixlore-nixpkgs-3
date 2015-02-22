From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] U9fs
Date: Sun, 22 Feb 2015 19:07:01 +0000
Message-ID: <6518.c75451556@nixpkgs.nixlore.dev>
In-Reply-To: <6518@nixpkgs.nixlore.dev>
References: <6518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6518#issuecomment-75451556
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I think @ehmry means client. This PR adds server support, but the client (the `9p` kernel module) is already available in a standard NixOS installation. Btw @ehmry, it would be nice if it was possible to serve multiple fs roots (through different sockets). Maybe implemented as `services.u9fs."/srv".listenStreams = ...`.

Also, there is already support for the `diod` 9p file server in NixOS (`services.diod`). I don't know anything about the differences between `diod` and `u9fs`, though.
