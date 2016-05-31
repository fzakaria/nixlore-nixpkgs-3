From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torbrowser: 5.5.5 -> 6.0
Date: Tue, 31 May 2016 14:06:24 +0000
Message-ID: <15854.c222699104@nixpkgs.nixlore.dev>
In-Reply-To: <15854@nixpkgs.nixlore.dev>
References: <15854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15854#issuecomment-222699104
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. :frowning: Do you maybe have tor running as a system service?

Just tested with the current master:

```
May 31 16:03:34.241 [notice] Tor v0.2.7.6 (git-7a489a6389110120) running on Linux with Libevent 2.0.22-stable, OpenSSL 1.0.1t and Zlib 1.2.8.
May 31 16:03:34.244 [notice] Tor can't help you if you use it wrong! Learn how to be safe at https://www.torproject.org/download/download#warning
May 31 16:03:34.248 [notice] Read configuration file "/nix/store/x4xv9xfcaxb2sz3kl68p82p1j80zpa0n-tor-browser-6.0/share/tor-browser/Browser/TorBrowser/Data/Tor/torrc-defaults".
May 31 16:03:34.248 [notice] Read configuration file "/nix/store/x4xv9xfcaxb2sz3kl68p82p1j80zpa0n-tor-browser-6.0/share/tor-browser/Browser/TorBrowser/Data/Tor/torrc".
May 31 16:03:34.301 [notice] Opening Socks listener on 127.0.0.1:9150
May 31 16:03:34.302 [notice] Opening Control listener on 127.0.0.1:9151
May 31 16:03:34.000 [notice] Parsing GEOIP IPv4 file /home/fpletz/.torbrowser4/Data/Tor/geoip.
May 31 16:03:34.000 [notice] Parsing GEOIP IPv6 file /home/fpletz/.torbrowser4/Data/Tor/geoip6.
May 31 16:03:34.000 [notice] Bootstrapped 0%: Starting
May 31 16:03:35.000 [notice] Bootstrapped 5%: Connecting to directory server
May 31 16:03:35.000 [notice] Bootstrapped 80%: Connecting to the Tor network
May 31 16:03:35.000 [notice] Bootstrapped 85%: Finishing handshake with first hop
May 31 16:03:36.000 [notice] Bootstrapped 90%: Establishing a Tor circuit
May 31 16:03:36.000 [notice] Tor has successfully opened a circuit. Looks like client functionality is working.
May 31 16:03:36.000 [notice] Bootstrapped 100%: Done
May 31 16:03:40.000 [notice] New control connection opened from 127.0.0.1.
May 31 16:03:40.000 [notice] New control connection opened from 127.0.0.1.
```

Testing if requests are in fact routed over tor succeeds, too.
