From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: fix cross-compilation
Date: Mon, 08 Jun 2020 15:07:02 +0000
Message-ID: <68895.c640689193@nixpkgs.nixlore.dev>
In-Reply-To: <68895@nixpkgs.nixlore.dev>
References: <68895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68895#issuecomment-640689193
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think it is just better to make them explicit for now. #58327 did not work to well as it caused a bunch of infinite recursion. This will be more verbose, but ultimately easier to debug I think, and we can point to the the verbosity after the fact as evidence if someone is trying to overhaul `callPackage` and friends.
