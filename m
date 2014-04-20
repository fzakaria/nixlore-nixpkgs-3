From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: add patch to lookup "dumpcap" in PATH
Date: Sun, 20 Apr 2014 09:49:59 +0000
Message-ID: <2237.c40891568@nixpkgs.nixlore.dev>
In-Reply-To: <2237@nixpkgs.nixlore.dev>
References: <2237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2237#issuecomment-40891568
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, the code that is changed to do lookup in PATH is only used by wireshark/tshark to find dumpcap. dumpcap, the thing that's typically setuid, is not affected by this patch.

wireshark and tshark should _not_ be installed setuid, so the fact that they now do lookup in PATH is not a security concern.

Does anyone have objections against merging this? (How else can we run wireshark on nixos in a safe way?)

(Related TODO: build wireshark with libcap so that it (dumpcap) drops as many privileges as possible.)
