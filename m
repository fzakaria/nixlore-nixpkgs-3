From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] World of Goo!
Date: Thu, 18 Oct 2012 22:22:21 +0000
Message-ID: <159.c9583567@nixpkgs.nixlore.dev>
In-Reply-To: <159@nixpkgs.nixlore.dev>
References: <159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159#issuecomment-9583567
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbenoist: I don't mind addressing comments so long as the expression keeps getting better and I keep learning about nix; everybody wins. 

fetchurl is a pretty integral part of nix and pretty set on curl. We could write a new build helper (wgeturl? fetchurlWget? fetchurl_wget?) that uses wget in a recursive mode that would traverse the URL, or call wget ourselves (as you suggested). 

I think I might just switch back to requireFile. 

@edolstra: is it better to use:

```
  arch = if stdenv.system == "x86_64-linux" then "supported"
   else throw "World of Goo is not supported on this platform"
```

Or:

```
  meta.plaforms = [ "x86_64-linux" ];
```
