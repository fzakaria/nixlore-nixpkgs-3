From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL peer certificate or SSH remote key was not OK (60)
Date: Sat, 12 Oct 2019 01:11:46 +0000
Message-ID: <70939.c541267840@nixpkgs.nixlore.dev>
In-Reply-To: <70939@nixpkgs.nixlore.dev>
References: <70939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70939#issuecomment-541267840
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I modify the `nix-daemon.service` systemd unit to include the following (`systemctl edit nix-daemon.service`), then it works!
```ini
[Service]
Environment="NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt"
```
~~But I don't understand why e,g, `nix-env` would work before for root and not my normal user?~~
Apparently root doesn't connect to the daemon so the `NIX_SSL_CERT_FILE` is available to read.

~~There seems to be a mechanism to propagate the invoking user environment to the daemon and builders? Is that what is not working?~~ Or is the `nix-daemon.service` unit missing the necessary environment variables?

My mistake. No environment propagation takes place, which points to the fact that the installed `nix-daemon.service` is incomplete/incorrect. I'll close this and open a ticket in Nix instead.
*Update:* See https://github.com/NixOS/nix/issues/3155.

*Edit*:
Looks like NixOS `nix-daemon` unit file adds `CURL_CA_BUNDLE` to the environment. I tried the same and it didn't work on my system:
https://github.com/NixOS/nixpkgs/blob/e8bc181154e310d81fc5f1cf11356b50bcffd303/nixos/modules/services/misc/nix-daemon.nix#L413-L415
