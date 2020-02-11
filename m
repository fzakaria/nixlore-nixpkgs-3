From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: remove superfluous dependency overrides
Date: Tue, 11 Feb 2020 13:04:58 +0000
Message-ID: <79816.c584624743@nixpkgs.nixlore.dev>
In-Reply-To: <79816@nixpkgs.nixlore.dev>
References: <79816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79816#issuecomment-584624743
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This indeed appears to be much faster for a large workspace:

```
this: 104% (12.29 real, 0.52 kernel, 12.26 user); 943872k resident
before: 108% (120.91 real, 4.05 kernel, 127.24 user); 5063676k resident
```

We do still instantiate the most depended-on crates dozens of times, but it is definitely more livable now.

r+
