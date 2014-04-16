From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl should try a different mirror if the original returned unexpected contents
Date: Wed, 16 Apr 2014 11:41:12 +0000
Message-ID: <2284.c40589213@nixpkgs.nixlore.dev>
In-Reply-To: <2284@nixpkgs.nixlore.dev>
References: <2284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2284#issuecomment-40589213
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, just to clarify, when I said that fetchurl should try another mirror, I don't mean just another nixos.org mirror, I also mean in the case that the url of the derivation is something like "mirror://gnu/", and if one of the GNU mirrors returns invalid data, fetchurl should delete the invalid file and try another one.

IMHO the same should be done in case the derivation has more than 1 url defined, e.g.:

```
src = fetchurl {
  urls = [
    "url1"
    "url2"
  ];
}
```
