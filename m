From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add basic nixos module for fish shell
Date: Wed, 11 Feb 2015 16:50:40 +0000
Message-ID: <5626.c73916475@nixpkgs.nixlore.dev>
In-Reply-To: <5626@nixpkgs.nixlore.dev>
References: <5626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5626#issuecomment-73916475
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for being a little late to the party here, but...

@lethalman, how much did you test this?  

`shellInit` `loginShellInit`, and `interactiveShellInit` don't appear to actually set up the proper initialization files, nor does this address the fact that fish is not sh-compatible, so that sourcing `${config.system.build.setEnvironment}` from a fish initialization file won't even work correctly.
