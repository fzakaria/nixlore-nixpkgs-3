From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riak-2.1.1: new package
Date: Tue, 21 Jul 2015 10:31:09 +0000
Message-ID: <7827.c123257534@nixpkgs.nixlore.dev>
In-Reply-To: <7827@nixpkgs.nixlore.dev>
References: <7827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7827#issuecomment-123257534
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be working now. Or, at least, the console comes up, and I can use `riak ping` to connect and assert that the node is up and running.

I tried writing a test, but `$master->succeed('riak ping');` always fails, despite the node appearing to be up. Normally `riak ping` prints a message to `stderr` on failure, but there isn't any output in the test. Not sure what's going on there, but if someone else with an interest in Riak wants to take a stab at writing a test, I'd appreciate it.
