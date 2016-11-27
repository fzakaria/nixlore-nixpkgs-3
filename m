From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: add overrideAttrs function
Date: Sun, 27 Nov 2016 21:15:11 +0000
Message-ID: <18660.c263148064@nixpkgs.nixlore.dev>
In-Reply-To: <18660@nixpkgs.nixlore.dev>
References: <18660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18660#issuecomment-263148064
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa sorry for being slow  to respond. The simple answer is `mkDerivation rec { .. }` is fairly common, and now suspect. Each case probably ought to be probably be a `mkDerivation (self: with self; { .. })`, because one probably wants other arguments to be updated based on overrides.

`rec { .. }` in general is kind of a smell for this reason.
