From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Tue, 20 May 2014 14:18:15 +0000
Message-ID: <2447.c43631357@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-43631357
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra you're right, with environment variables you can tweak per package which is purer.

However, right now that is problematic outside NixOS: Many environment variables are set in NixOS modules that should probably be set in the user environment when using only nix-env. Examples: TZDIR, CURL_CA_BUNDLE, OPENSSL_X509_CERT_FILE
Maybe using nix-env should cause these to be set to the profile versions instead of the system ones.

Another problem I have with environment variables is that they're a bit brittle, you lose them when using sudo.

Perhaps in the case of libc, it should be hardcoded to look under `/etc/zoneinfo`?
