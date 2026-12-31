From: "eyduh" <eyduh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Could not acquire lock
Date: Thu, 31 Dec 2026 14:45:29 +0000
Message-ID: <398370.c8257115354@nixpkgs.nixlore.dev>
In-Reply-To: <398370@nixpkgs.nixlore.dev>
References: <398370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398370#issuecomment-8257115354
X-GitHub-Login: eyduh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into this recently after a grafana deployment stalled during the switch. after cancelling and trying to run the rebuild again I ran into this.

```
lslocks --output-all | grep switch-to-configuration.lock
.switch-to-conf 163663  FLOCK          10389   0:26  WRITE 0          0          0 /run/nixos/switch-to-configuration.lock                                                                          163663,.switch-to-conf,3

```
