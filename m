From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "DNSSEC validation failed" when enabling resolved
Date: Sat, 10 Aug 2019 20:50:20 +0000
Message-ID: <66451.c520178760@nixpkgs.nixlore.dev>
In-Reply-To: <66451@nixpkgs.nixlore.dev>
References: <66451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66451#issuecomment-520178760
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems likely that (A) some on-path network device is mangling the DNS packets, and/or (B) your upstream resolver itself might be missing/blocking these records (intentionally or not).  These things happen quite commonly, I believe, though I have very little experience/knowledge about the systemd-resolved client in particular.

If you capture the DNS traffic from resolved upstream (e.g. via wireshark or tcpdump), I can tell you whose fault it is... or you can first try different upstream nameservers &ndash; though that would only help with (B) by itself and probably not (A).
