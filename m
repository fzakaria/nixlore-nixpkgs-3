From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riak-2.1.1: new package
Date: Tue, 21 Jul 2015 13:02:04 +0000
Message-ID: <7827.c123297532@nixpkgs.nixlore.dev>
In-Reply-To: <7827@nixpkgs.nixlore.dev>
References: <7827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7827#issuecomment-123297532
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I managed to fix the test. Redirecting stderr to stdout allowed me to see the problem: `succeed(...)`  doesn't  inherit the environment variables from the unit, so I had to supply those, otherwise `riak ping` doesn't know how to locate the server.

So, now we have working test too.
