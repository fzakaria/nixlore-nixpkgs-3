From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME breaks in 17.03 stable
Date: Sat, 01 Apr 2017 13:08:43 +0000
Message-ID: <24529.c290919091@nixpkgs.nixlore.dev>
In-Reply-To: <24529@nixpkgs.nixlore.dev>
References: <24529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24529#issuecomment-290919091
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `-R`, my nixops deploy has finsihed now.

It took a long time though (hanging at the systemd service activation for ~10 minutes or so).

In `journalctl`, the line

`Apr 01 12:53:22 myhost1 acme-example.com-start[14016]: 2017-04-01 12:53:22,957:DEBUG:requests.packages.urllib3.connectionpool:395: https://acme-v01.api.letsencrypt.org:443 "POST /acme/new-authz HTTP/1.1" 201 1001`

which is much later than when the systemd service activation started at around `Apr 01 12:44:19 myhost1 systemd[1]: Started Nix Daemon.`
