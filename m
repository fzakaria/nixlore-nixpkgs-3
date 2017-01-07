From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Sat, 07 Jan 2017 16:59:41 +0000
Message-ID: <21734.c271095457@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-271095457
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very much :+1: for a `src.json` for derivations. I do think the JSON should be slightly different. The arguments you have to pass to your prefetcher are basically the same as the fetcher uses. Therefore, I think its better to have `type` corresponding to the function and `args` for the arguments the fetcher needs, instead of mixing arguments with the fetcher.
```json
{
  "type" : "fetchurl",
  "args" : {
      "url" : "http://...",
      "sha256" : "fsf45"
  }
}
```
A logical improvement might then be making `-i` and `-o` optional, so that when only one file is passed it would overwrite the file but then with the additional arguments like the hash. Or it would automatically work on `src.json`.
