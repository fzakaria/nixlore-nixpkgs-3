From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl reload causes Prosody to read wrong configuration file
Date: Thu, 04 Jun 2020 21:02:44 +0000
Message-ID: <72367.c639114762@nixpkgs.nixlore.dev>
In-Reply-To: <72367@nixpkgs.nixlore.dev>
References: <72367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72367#issuecomment-639114762
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving to unstable is not an option for me unless stuff were actively broken.

With Prosody 0.11.5 on 20.03, the log output for reloading does not reference /nix/store paths anymore, but I still get:

```
Jun 04 22:59:36 bet systemd[1]: Reloading Prosody XMPP server.
Jun 04 22:59:36 bet systemd[1]: Reloaded Prosody XMPP server.
Jun 04 22:59:36 bet prosody[1081]: mod_posix: Received SIGHUP
Jun 04 22:59:36 bet prosody[1081]: startup: Reloading configuration file
Jun 04 22:59:36 bet prosody[1081]: example.com:tls: Creating context for c2s
Jun 04 22:59:36 bet prosody[1081]: certmanager: Searching /etc/prosody/certs for a key and certificate for example.com...
Jun 04 22:59:36 bet prosody[1081]: certmanager: No certificate/key found for example.com
Jun 04 22:59:36 bet prosody[1081]: certmanager: Searching /etc/prosody/certs for a key and certificate for com...
Jun 04 22:59:36 bet prosody[1081]: certmanager: No certificate/key found for com
Jun 04 22:59:36 bet prosody[1081]: example.com:tls: Creating context for s2sout
Jun 04 22:59:36 bet prosody[1081]: certmanager: Searching /etc/prosody/certs for a key and certificate for example.com...
Jun 04 22:59:36 bet prosody[1081]: certmanager: No certificate/key found for example.com
Jun 04 22:59:36 bet prosody[1081]: certmanager: Searching /etc/prosody/certs for a key and certificate for com...
Jun 04 22:59:36 bet prosody[1081]: certmanager: No certificate/key found for com
Jun 04 22:59:36 bet prosody[1081]: example.com:tls: Creating context for s2sin
Jun 04 22:59:36 bet prosody[1081]: certmanager: Searching /etc/prosody/certs for a key and certificate for example.com...
Jun 04 22:59:36 bet prosody[1081]: certmanager: No certificate/key found for example.com
Jun 04 22:59:36 bet prosody[1081]: certmanager: Searching /etc/prosody/certs for a key and certificate for com...
Jun 04 22:59:36 bet prosody[1081]: certmanager: No certificate/key found for com
```

However, my client doesn't complain about invalid certs when connecting after the server reload, so either Prosody eventually seems to pick up the correct certificate or it continues with the previous certificate.
