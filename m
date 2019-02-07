From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi module doesn't open port 6789
Date: Thu, 07 Feb 2019 10:19:40 +0000
Message-ID: <55377.c461362040@nixpkgs.nixlore.dev>
In-Reply-To: <55377@nixpkgs.nixlore.dev>
References: <55377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55377#issuecomment-461362040
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The UniFi iOS app has 2 features that rely on this port. The first is the WiFi Throughput test and the second is the Heatmap overlay.

IMO all L3 ports should be opened except for 8443, and the only reason to exclude 8443 by default is because the operator may wish to configure a server on port 443 to proxy the unifi controller (which is exactly what I’m doing, using `caddy`), which would make port 8443 redundant. But the other ports (including 6789) don’t have the potential for being proxied like the web GUI does.
