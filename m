From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellSrc2nix: disallow substitutes
Date: Mon, 17 Oct 2022 16:02:16 +0000
Message-ID: <49829.c1281104668@nixpkgs.nixlore.dev>
In-Reply-To: <49829@nixpkgs.nixlore.dev>
References: <49829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49829#issuecomment-1281104668
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akshaymankar you can just override all your `callCabal2nix` with `allowSubstitutes = true;`, this could be done in a overlay, something like:

```
selfh: superh: {
    callCabal2nix = name: path: args: (superh.callCabal2nix name path args).overrideAttrs(_old: { allowSubstitutes = true; });
}
```

However, I'm curious you are raising this question right now. Maybe it is related to https://github.com/NixOS/nixpkgs/pull/194753 that I'm trying to merge now?
