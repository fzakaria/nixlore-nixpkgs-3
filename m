From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to override "disabled" attribute with overridePythonAttrs
Date: Wed, 30 Mar 2022 11:40:24 +0000
Message-ID: <48663.c1083031627@nixpkgs.nixlore.dev>
In-Reply-To: <48663@nixpkgs.nixlore.dev>
References: <48663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48663#issuecomment-1083031627
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is suggested to switch to `meta.broken`, which I think is good, however, I'd still like to add an additional message to it. The only way I see is to use trace, but I am not sure whether that is permitted. Since evaluation fails anyway, I think it should be OK.

In `mk-python-derivation` we would have then
```
broken = lib.traceIf disabled "${name} not supported for interpreter ${python.executable}" disabled;
```

See also https://github.com/NixOS/nixpkgs/pull/109407 and it's follow-up https://github.com/NixOS/nixpkgs/pull/140325. I like https://github.com/NixOS/nixpkgs/pull/140325#issuecomment-981957417.
