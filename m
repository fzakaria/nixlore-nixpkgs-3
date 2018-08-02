From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't pass extra arguments to cabal2nix
Date: Thu, 02 Aug 2018 23:12:07 +0000
Message-ID: <44377.c410096094@nixpkgs.nixlore.dev>
In-Reply-To: <44377@nixpkgs.nixlore.dev>
References: <44377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44377#issuecomment-410096094
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `callCabal2nix` is defined as a function that takes its arguments individually instead of via an attribute set (i.e. `callCabal2nix = name: src: args: ...`) we can't add an `extraCabal2nixOptions` argument without breaking existing invocations. 

So if we want this we need to add a new function and define `callCabal2nix` in terms of it.

Do you know a good name for it?
