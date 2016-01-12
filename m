From: "drvink" <drvink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Tue, 12 Jan 2016 18:46:35 +0000
Message-ID: <1248.c171009611@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-171009611
X-GitHub-Login: drvink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to remark that I had the same symptom (slow Emacs startup), and before I even looked to see if anyone had reported a similar issue, I straced Emacs, saw references to my system's hostname, immediately checked `/etc/hosts`, and grumbled upon finding that it had no entry for it--just`127.0.0.1 localhost` and `::1 localhost`. So I added `networking.extraHosts` to `/etc/nixos/configuration.nix`:

``` nix
networking = rec {
  hostName = "myhostname";
  extraHosts = "127.0.0.1 ${hostName}";
};
```

...and it solved the problem, just as it has 99% of the time in the past thirty years I've come across a sluggishly-misbehaving Unix machine that was missing an entry for itself in `/etc/hosts`. :)

This really ought to be the default, with an option to disable it if desired.
