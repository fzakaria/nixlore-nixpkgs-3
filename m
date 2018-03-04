From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.2.4 -> 2.3.0
Date: Sun, 04 Mar 2018 13:37:43 +0000
Message-ID: <36281.c370229959@nixpkgs.nixlore.dev>
In-Reply-To: <36281@nixpkgs.nixlore.dev>
References: <36281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36281#issuecomment-370229959
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I you don't specify a path it defaults to `keepassxc-proxy`:

```console
$ cat /home/joerg/.mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json
{
    "allowed_extensions": [
        "keepassxc-browser@keepassxc.org"
    ],
    "description": "KeePassXC integration with native messaging support",
    "name": "org.keepassxc.keepassxc_browser",
    "path": "/nix/store/vrjh4h32mw8ffnjx5kgy6w3k08gwg1gr-keepassxc-2.3.0/bin/keepassxc-proxy",
    "type": "stdio"
}
```

However this path might be garbage collected eventually.
Therefore a patch to replace it by the output of  `which keepassxc-proxy` might be sensible.
Anyone who is more experience with C++/QT?
