From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Wed, 25 Jan 2017 16:37:31 +0000
Message-ID: <21495.c275159078@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-275159078
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deepfire sorry to bug you with this but while trying your suggestion I have had a collision problem when running `nix-shell`. I don't know how to git rid of it. Here are all the files involved:

http://pastebin.com/jrSD1gKU

Of course I did try to `nix-collect-garbage -d`  but it does not make any difference.

I discover that the couple (`trifecta`, `intero`) is the culprit. For some reason with the same pinned nixpkgs, both of them bring 2 different hash for the `scientific` derivation (same version).

I have tried this with stable and 2 pinned versions of nixpkgs, no luck.
The most recent version I have tried is
```
{
  "url": "https://github.com/NixOS/nixpkgs.git",
  "rev": "30a94deac57c3498e4a9ed6e7bdc8056a60ece04",
  "date": "2017-01-24T15:56:36+01:00",
  "sha256": "1hja7j9qh1g64106asbkxwgrgd3rihl1b2v2lgac3fkpjy27nly3"
}
```
So I am not sure if it is at all possible to make the recipe works if one of the deps is `trifecta`.

@peti Any idea ?
