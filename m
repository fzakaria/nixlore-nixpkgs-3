From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: init at 0.1.0
Date: Tue, 19 Feb 2019 17:59:47 +0000
Message-ID: <53878.c465242043@nixpkgs.nixlore.dev>
In-Reply-To: <53878@nixpkgs.nixlore.dev>
References: <53878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53878#issuecomment-465242043
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I reopened it with a version that is nothing alike the one I originally opened it with. Here are some of its features: https://github.com/msteen/nix-prefetch#features

@bhipple It does also support any package defining a `src` or `srcs` attribute, so this makes the use case you described, prefetching the sources before disconnecting from the internet, more convenient.

@danbst It got completions including autcomplete for the fetcher arguments for both `bash` and `zsh`.

@7c6f434c I think I have now covered all fetchers I could find with `nix-prefetch --list --deep` that disabled TLS verification by monkey patching them or for the builtin fetchers, by leveraging `nix-prefetch-url` (which does verify TLS).
