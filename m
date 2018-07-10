From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [wip] haskell: add core libraries logic to remove need for global package db
Date: Tue, 10 Jul 2018 19:42:18 +0000
Message-ID: <43300.c403942646@nixpkgs.nixlore.dev>
In-Reply-To: <43300@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300#issuecomment-403942646
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think they accomplish the same thing - just in different ways. Both should reduce closure sizes.

Pros of this approach:
- Avoids rebuilding GHC.
- Meant as a stopgap fix until we can split the GHC compiler from its core libraries (more work on GHC is needed for this to be possible IIUC).
- Doesn't rely on multiple outputs (perhaps this is a con for some but IMO having a separate output for each library is kind of an abuse of the idea of multiple outputs).

Cons of this approach:
- You end up with two copies of each core library in your Nix store.
- Requires keeping track of name + version of every core library in the GHC compiler (more maintenance especially because it looks like they change from version to version).
