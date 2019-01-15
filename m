From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Tue, 15 Jan 2019 21:35:11 +0000
Message-ID: <41147.c454560361@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-454560361
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, I've fixed a bug in patch above, here's new result:
```
$ nix-build --no-out-link ./nixos -A system 2>&1 | grep trace | sort | uniq -c | sort -k1nr
    817 trace: downloadToTemp, postFetch, recursiveHash
    628 trace: isMirror
    366 trace: NORMAL_URL
    122 trace: postFetch
     60 trace: urls
      5 trace: isMirror, urls
      3 trace: downloadToTemp, isMirror, postFetch, recursiveHash
      2 trace: curlOpts, downloadToTemp, postFetch, recursiveHash
```
Out of ~1800 fetchurl calls only 337 will be replaced with builtin fetchurl. So, I'd say, this PR is too much ahead of time.

I wonder also if it's possible to add netrc for fetchurl via overlay.
