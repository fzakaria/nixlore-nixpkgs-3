From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: add `pipe` function
Date: Sun, 20 Oct 2019 21:10:14 +0000
Message-ID: <71348.c544292978@nixpkgs.nixlore.dev>
In-Reply-To: <71348@nixpkgs.nixlore.dev>
References: <71348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71348#issuecomment-544292978
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never really felt much need for such a function. Regular function composition seems fine to me, especially if one forgoes the dogma of indenting after parens 😉

For example
```nix
pipe [ 3 4 ] [
  (map toString)
  (map (s: s + "\n"))
  concatStrings
]
```
vs.
```nix
concatStrings
(map (s: s + "\n")
(map toString
([ 3 4 ])))
```
or
```nix
concatStrings
(map (s: s + "\n")
(map toString [ 3 4 ]))
```
Where I concede that the ending run of parens is a bit of a nuisance.

An example from Home Manager: https://github.com/rycee/home-manager/blob/024d1aa227978fe2dae2fb3e56bab9a7237c2401/modules/programs/firefox.nix#L212-L216
