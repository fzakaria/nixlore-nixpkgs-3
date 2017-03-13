From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.'@captainsafia/legit': init at 2.0.1
Date: Mon, 13 Mar 2017 21:38:06 +0000
Message-ID: <23509.c286251961@nixpkgs.nixlore.dev>
In-Reply-To: <23509@nixpkgs.nixlore.dev>
References: <23509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23509#issuecomment-286251961
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just notices, when I build the package with sandbox enabled, I get the following unhandled error:
```
> @captainsafia/legit@2.0.1 postinstall /nix/store/87dv738w4kdwc5648vlwz924lskqyyz3-node-_at_captainsafia_slash_legit-2.0.1/lib/node_modules/@captainsafia/legit
> mkdir -p licenses && node src/load-licenses.js

{ FetchError: request to https://api.github.com/licenses failed, reason: getaddrinfo ENOTFOUND api.github.com api.github.com:443
    at ClientRequest.<anonymous> (/nix/store/87dv738w4kdwc5648vlwz924lskqyyz3-node-_at_captainsafia_slash_legit-2.0.1/lib/node_modules/@captainsafia/legit/node_modules/node-fetch/index.js:133:11)
    at emitOne (events.js:96:13)
    at ClientRequest.emit (events.js:188:7)
    at TLSSocket.socketErrorListener (_http_client.js:310:9)
    at emitOne (events.js:96:13)
    at TLSSocket.emit (events.js:188:7)
    at connectErrorNT (net.js:1022:8)
    at _combinedTickCallback (internal/process/next_tick.js:74:11)
    at process._tickCallback (internal/process/next_tick.js:98:9)
  name: 'FetchError',
  message: 'request to https://api.github.com/licenses failed, reason: getaddrinfo ENOTFOUND api.github.com api.github.com:443',
  type: 'system',
  errno: 'ENOTFOUND',
  code: 'ENOTFOUND' }
(node:675) UnhandledPromiseRejectionWarning: Unhandled promise rejection (rejection id: 1): TypeError: Cannot read property 'forEach' of undefined
npm WARN @captainsafia/legit@2.0.1 No repository field.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/87dv738w4kdwc5648vlwz924lskqyyz3-node-_at_captainsafia_slash_legit-2.0.1
patching script interpreter paths in /nix/store/87dv738w4kdwc5648vlwz924lskqyyz3-node-_at_captainsafia_slash_legit-2.0.1
```
But it seems that this error can be easily fixed with a download during build.
