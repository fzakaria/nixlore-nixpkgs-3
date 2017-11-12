From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package hexd and pixd
Date: Sun, 12 Nov 2017 21:10:01 +0000
Message-ID: <31567.c343767988@nixpkgs.nixlore.dev>
In-Reply-To: <31567@nixpkgs.nixlore.dev>
References: <31567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31567#issuecomment-343767988
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you remember to update the derivation name/version, which in turn makes a change in the url passed to fetchurl?

If you did, then it's a bug. If you didn't, it's a feature. (Oh, wait. You're using fetchFromGitHub... Well, it's just a wrapper around fetchurl.)

fetchurl re-downloads if the name or sha256 changes. Most often "name" is not passed directly to fetchurl, instead it takes "name" from the basename of the URL.

If there is no change in inputs for fetchurl, it returns the cached artifact (which is uniquely identified by its hash).

I mostly change the first few chars of the hash to "00000...." and rebuild the package. Then update the hash according to the error message. There is also a tool called nix-prefetch-url which can be used.
