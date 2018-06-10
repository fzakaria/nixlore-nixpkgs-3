From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: explain assert condition -> package != null;
Date: Sun, 10 Jun 2018 08:31:04 +0000
Message-ID: <41650.c396031416@nixpkgs.nixlore.dev>
In-Reply-To: <41650@nixpkgs.nixlore.dev>
References: <41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41650#issuecomment-396031416
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read it, it was more than a half year ago.
And as I already said, it broke my head. Assert in manual looks like this:
```nix
assert e1; e2 #;?
```
and assert in real life looks like this:
```nix
{ enableFeature ? false, package ? null
}:

assert enableFeature -> package !=null;
```

I deliberately over exaggerate.

Asked maybe to add live example.

If you think this is obvious, ok.
