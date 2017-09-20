From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Wed, 20 Sep 2017 14:52:44 +0000
Message-ID: <26805.c330877063@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-330877063
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej I mainly just ensure that things build, not that they run well. See also http://hydra.nixos.org/jobset/nixpkgs/cross-trunk and  http://hydra.nixos.org/jobset/nixpkgs/ericson2314-cross-trunk. Before I started, many of those were technically succeeding, but in fact were native builds in disguise, so at least I'm not the only one to care more about building than running :).

When I got rid of my temporary sed hacks on `cc-wrapper` (after getting rid of `gcc-cross-wrapper`), those tests regressed majorly, as there was no way to properly tell `cc-wrapper` it's role (though at least it is fully capable of doing the right thing once told). I was hoping I'd soon merge this after fixing everything, but it still unfortunately breaks lots of things, and stuff like the revert of https://github.com/NixOS/nixpkgs/pull/28557 slowed things down a bit too.

Documentation-wise, this adds a bunch of stuff to the stdenv section on specifying dependencies.
