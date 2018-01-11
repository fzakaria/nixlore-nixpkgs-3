From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass does not taltk to firefox 57
Date: Thu, 11 Jan 2018 16:18:37 +0000
Message-ID: <33748.c356978749@nixpkgs.nixlore.dev>
In-Reply-To: <33748@nixpkgs.nixlore.dev>
References: <33748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33748#issuecomment-356978749
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Unfortunately I think this is unfixable at the moment~ (the issue is patched around in nixpkgs build of firefox). Firefox expects native messaging manifests to be found in `/usr/{lib,lib64}/mozilla/native-messaging-hosts/` (Chrome uses `/etc/`). This means there's no way to expose manifest files on NixOS on the system level.

You can work around it by linking the firefox manifest from `browserpass` into `~/.mozilla/native-messaging-hosts/com.dannyvankooten.browserpass.json`. Something like this should do it:
```
mkdir -p ~/.mozilla/native-messaging-hosts/
ln -s $(nix-build '<nixpkgs>' -A browserpass)/lib/mozilla/native-messaging-hosts/com.dannyvankooten.browserpass.json ~/.mozilla/native-messaging-hosts/
```
Relevant Firefox bug: https://bugzilla.mozilla.org/show_bug.cgi?id=1318461
