From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memtest: Allow user to specify memtest86+ boot parameters
Date: Tue, 21 Jan 2014 17:46:06 +0000
Message-ID: <1562.c32909767@nixpkgs.nixlore.dev>
In-Reply-To: <1562@nixpkgs.nixlore.dev>
References: <1562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1562#issuecomment-32909767
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra To specify a serial console, for instance (as in the provided example).
I needed it because I have a server without a monitor or keyboard attached, and the only way I can interact with it during boot is via the serial console.

Here's the full list of the (apparently undocumented) parameters that memtest86+-5.01 accepts:
- console=xxx: set up a serial console
- btrace: enable boot trace
- maxcpus=xxx: limit number of CPUs
- onepass: Run one pass and exit if there are no errors
- tstlist=xxx: Setup a list of tests to run
- cpumask=xxx: Set a CPU mask to select CPUs to use for testing
