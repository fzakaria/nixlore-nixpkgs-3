From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `host` fails on 18.03
Date: Fri, 30 Mar 2018 03:13:34 +0000
Message-ID: <38072.c377433953@nixpkgs.nixlore.dev>
In-Reply-To: <38072@nixpkgs.nixlore.dev>
References: <38072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38072#issuecomment-377433953
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.  At first this looked like a format string leaked into the configure file, but looking into it I think this is "correct" and is used to indicate "zone"s.

Can you:

* Post result of `host -V` and perhaps `readlink -f $(which host)`?
* Confirm behavior using 18.03's "host" with `nix run -f channel:nixos-18.03 host -c host -t a google.com`?
* See if the newer bind (which provides host) resolves the issue? Changelog looks promising, considering it's only a minor version bump: `nix run -f channel:nixos-unstable host -c host -t a google.com`
