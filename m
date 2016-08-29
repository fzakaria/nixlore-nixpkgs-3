From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Mon, 29 Aug 2016 13:31:26 +0000
Message-ID: <17933.c243124333@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-243124333
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ericsagnes -- excellent work! Something I missed before, that disappeared in the reworkings is that there's no longer an `ExecStop`. `ExecStop` should definitely run `ip link del dev ${name}`. 

Unrelated question: How does `script` work in NixOS? Does this actually get wired up to `ExecStart`? What's the advantage of doing it how you have it rather than having a series of `ExecStart` lines?

As for your questions:

It might be less confusing to have for the example these IPs instead:

```
...
ips = [192.168.20.4/24]
...
peers = {
   allowed-ips = [192.168.20.1/32]
...
}
```

One use of `postSetup` that might be useful is adding a custom DNS server, depending on how the user likes to manage DNS. For example, on my system I use [resolvconf](https://en.wikipedia.org/wiki/Resolvconf) a silly little tool. After bringing up a WireGuard interface I usually run something like `printf 'nameserver 10.200.100.1' | resolvconf -a wg0 -m 0`, and when shutting the interface down (`postShutdown`?) I usually run something like `resolvconf -d wg0`. But that's just me.
