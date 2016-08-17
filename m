From: "mfine" <mfine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: always write ssh keys
Date: Wed, 17 Aug 2016 20:59:31 +0000
Message-ID: <17803.c240546300@nixpkgs.nixlore.dev>
In-Reply-To: <17803@nixpkgs.nixlore.dev>
References: <17803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17803#issuecomment-240546300
X-GitHub-Login: mfine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pawelpacana btw, out of curiosity, how do you configure your builds in buildkite-agent? I'm trying to figure out how to bring in the needed dependencies for each build. I tried something like this:

```
nix-shell -p gnumake
make
```

but I get `error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied` - would love to hear how you setup your environment to work with buildkite.
