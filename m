From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest.gocd-{agent,server}: port to python
Date: Tue, 03 Dec 2019 23:35:34 +0000
Message-ID: <74082.c561406068@nixpkgs.nixlore.dev>
In-Reply-To: <74082@nixpkgs.nixlore.dev>
References: <74082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74082#issuecomment-561406068
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gocd-agent` test still fails, but the `gocd-server` test succeeds.

Turns out, now it's mandatory to pass some credentials while registering agents to a server.

The gocd server adds an `autoregister` key to the config file it generates, which would need to be passed to the client, after the server has spun up.

As I don't maintain the gocd NixOS modules, and only intended to port these tests to python (which were entirely broken before) I don't feel like I should pick this up myself, and leave it up to the maintainers.

I marked the gocd-agent test as broken, because that's what it still is.
