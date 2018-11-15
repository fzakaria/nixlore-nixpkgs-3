From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass not working ("Error: Specified native messaging host not found.")
Date: Thu, 15 Nov 2018 19:58:24 +0000
Message-ID: <50425.c439170407@nixpkgs.nixlore.dev>
In-Reply-To: <50425@nixpkgs.nixlore.dev>
References: <50425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50425#issuecomment-439170407
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/47340 and https://github.com/NixOS/nixpkgs/issues/33748. We patch firefox to look for the host.json manifest in the correct place, but it looks like the patch no longer works.

The workaround is adding the json manifest to `~/.mozilla/native-messaging-hosts`. Something like this should most likely do the trick:
```bash
mkdir -p ~/.mozilla/native-messaging-hosts
ln -s /run/current-system/sw/lib/mozilla/native-messaging-hosts/com.dannyvankooten.browserpass.json ~/.mozilla/native-messaging-hosts/
