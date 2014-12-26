From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Add support for GHCJS
Date: Fri, 26 Dec 2014 11:21:05 +0000
Message-ID: <5463.c68136832@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463#issuecomment-68136832
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk, 

> I didn't bother to remove the lens-4.4 package because I don't know the policy regarding multiple package versions in nixpkgs and when to remove older versions.

technically, lens-4.4 isn't _removed_ from Nixpkgs. We're talking about it in the context of a PR that wants to _add_ it. It's probably not a good idea to add an obsolete package if it's not needed by anything else, which seems to be the case here.

Generally speaking, Nixpkgs keeps only the latest version of everything unless there's an important reason not to, i.e. we keep older package versions around if they are vital for compiling something else. I'm pretty sure that convention has been documented somewhere, but I'm afraid I don't know where.
