From: "f--t" <f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: 1.0.0 -> 1.0.1
Date: Sun, 21 Oct 2018 06:38:25 +0000
Message-ID: <48191.c431643192@nixpkgs.nixlore.dev>
In-Reply-To: <48191@nixpkgs.nixlore.dev>
References: <48191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48191#issuecomment-431643192
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa 
It seems there are two std test suits that currently don't pass which breaks the build, Sockets and Distributed. Failure in Distributed looks related to Sockets. If the breaking tests at `Sockets` are reordered such that they're first in the test file; all the tests seem to pass. I think the failing test all have something to do with DNS. I'm not sure why they don't fail upstream!
