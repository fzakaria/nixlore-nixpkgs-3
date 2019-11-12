From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 200 nixos-containers
Date: Tue, 12 Nov 2019 18:22:14 +0000
Message-ID: <67970.c553031044@nixpkgs.nixlore.dev>
In-Reply-To: <67970@nixpkgs.nixlore.dev>
References: <67970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67970#issuecomment-553031044
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting .... that sounds like a bug to me? Wonder whats up here....   Setting the `NOFILE` thrrough systemd should defenitely work.

How about setting `LimitNOFILE` directly on the systemd service? (Instead of through `systemd.conf`)

e.g.:

```
serviceConfig.LimitNOFILE=128k:512k
```
