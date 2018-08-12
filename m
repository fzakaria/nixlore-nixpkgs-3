From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make it possible to override VSCode version
Date: Sun, 12 Aug 2018 07:46:16 +0000
Message-ID: <44897.c412325170@nixpkgs.nixlore.dev>
In-Reply-To: <44897@nixpkgs.nixlore.dev>
References: <44897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44897#issuecomment-412325170
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I don't understand the motivation here. The normal way to override a version in nixpkgs is exactly

```
drv.overrideAttrs(oa : {
  src = ...
};
```

If this is also possible in this package, why do we need to make it possible using `override` instead of `overrideAttrs`?
