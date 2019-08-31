From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] google-compute-config.nix: fix comments, update google-*.service units, fix paths in gce
Date: Sat, 31 Aug 2019 23:49:35 +0000
Message-ID: <67848.c526873598@nixpkgs.nixlore.dev>
In-Reply-To: <67848@nixpkgs.nixlore.dev>
References: <67848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67848#issuecomment-526873598
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also verified startup and shutdown scripts configured in metadata are properly executed:

```
	metadata {
        enable-oslogin = "TRUE"
		startup-script = "echo METADATA > /var/lib/start.txt"
		shutdown-script = "echo METADATA > /var/lib/stop.txt"
	}
```
