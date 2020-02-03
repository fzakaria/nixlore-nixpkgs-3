From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docloud: init at 1.0.375
Date: Mon, 03 Feb 2020 23:58:41 +0000
Message-ID: <78874.r352646191@nixpkgs.nixlore.dev>
In-Reply-To: <78874@nixpkgs.nixlore.dev>
References: <78874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78874#pullrequestreview-352646191
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not going to lie, this package is "smelly":

- [versioning](https://pypi.org/project/docloud/#history) looks like incremental releases
- no tests

I guess the dependency list is small and stable. But I'm not really convinced this belongs in nixpkgs.

Looking at the example for [qiskit](https://github.com/Qiskit/qiskit-iqx-tutorials/blob/master/qiskit/fundamentals/1_getting_started_with_qiskit.ipynb) (which is the end goal), it's meant to be consumed as an sdk, which means it will have to play well with the rest of t he python-ecosystem.

My main concern is that the nixpkgs python ecosystem (which has a pretty fast and steady cadence), may make this really fragile (E.g, one of the new 27 dependencies is broken, now it's broken too).

If you're willing to be active and maintain these package set I'll be cooperative in getting it in, but generally it's the case that the core contributors take the lion share of having to maintain these packages.

For example, the google package set right now has namespace issues so it's horribly broken at the moment. But I don't have the time or cares to fix it, and the original maintainer is longer able to be found.
