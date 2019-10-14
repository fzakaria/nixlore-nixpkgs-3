From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Various software refuses to bind to it's listenaddress
Date: Mon, 14 Oct 2019 12:57:26 +0000
Message-ID: <71106.c541661716@nixpkgs.nixlore.dev>
In-Reply-To: <71106@nixpkgs.nixlore.dev>
References: <71106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71106#issuecomment-541661716
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `networkd`  is managing the `lo` interface by default seems undesirable to me. We should probably exclude it in the generated config.  For completeness sake, could you post
```
$ cat /etc/systemd/network/99-main.network
```
here?

`networkd` managing the `lo` interface _should_ be supported as far as I understand.  That stuff goes bananas after suspend sounds like an upstream `systemd-networkd` issue to me.  and should probably be filed as a bug with the systemd project.  I'd like to try to reproduce this on a non-NixOS distro using your `99-main.network` and then see if we can file an upstream issue for it. 

For you to get further and not have a buggy experience, I advice to make `lo` explicitly unmanaged by default like in the issue @alexbakker linked. We should also probably make this the default; and backport it to 19.09.
