From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager unable to save OpenVPN settings properly
Date: Tue, 14 Nov 2017 07:12:23 +0000
Message-ID: <30235.c344166441@nixpkgs.nixlore.dev>
In-Reply-To: <30235@nixpkgs.nixlore.dev>
References: <30235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30235#issuecomment-344166441
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is dconf related, since nm-applet can create the vpn connection successfully.  It just set a wrong value for vpn.data:
```
$ nmcli conn edit vpn
nmcli> goto vpn
nmcli> goto data
nmcli> print
data: cert-pass-flags = 0, cert = /home/gebner/.vpn/ca.crt, ca = /home/gebner/.vpn/ca.crt, connection-type = tls, remote = ....
```
