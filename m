From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Tue, 10 Apr 2018 01:07:32 +0000
Message-ID: <38624.c379941346@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-379941346
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I'm not sure if it makes sense to sign binaries from inside a build. It's an impurity

So what I'm hoping is to create a kind of wrapper for them. That way you can still get the "pure" derivation. 

>  and allowing any untrusted user to sign binaries doesn't sound safe to me (if that's even possible)

Well it will go in the user's config option. So the untrusted user will already need to have access to a keychain in the first place. I guess an open question will be whether Nix can be tricked into giving up the "config" options (hopefully it stays private). If not, we can probably setup a file to hold the keychain and make it readable by "nixbld" group.
