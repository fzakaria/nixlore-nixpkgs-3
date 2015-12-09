From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Wed, 09 Dec 2015 15:45:02 +0000
Message-ID: <1248.c163297859@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-163297859
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of these look normal to me, `hostname` does exactly the same thing
when run on my machine.

Except it timeouts on DNS requests ("Timeout" in `poll`s in the trace).
With the information you've shown till now I would guess that the
problem is outside of NixOS.

If you think that the problem is with NixOS then:
- Can you run _the_ problematic command under `strace` or describe what
  is the problem with the traces you've shown here?
  
  (If the program forks under `strace` (`hostname` doesn't), you can do
  `strace -f`, e.g. `strace -f emacs` to trace its children. I
  absolutely wouldn't want to read that, unless it's a last resort.)
- Is your primary problem a `emacs` problem? Are you sure that your
  `emacs` problem is `hostname` problem? Why?
- Please document any changes you do to `configuration.nix` or paste
  contents of all the generated `hosts`, `resolve.conf` and
  `nsswitch.conf` files along with the traces. E.g. it's unclear
  whenever `strace hostname -a` is a trace with which `/etc/hosts`.
- Don't "snip" pieces from the traces and other outputs of commands.
- If possible, boot the system with the older generation from boot menu
  (the one that worked) and post the traces from there.

Meanwhile, with "not a NixOS problem" hypothesis in mind I would

1) try to run the problematic command with `services.nscd.enable` set to
   both possible values in `configuration.nix` and compare the traces
   (possibly in both generations, if you don't have the the previous
   generation's config you can hack around this by disabling `nscd` and
   then `rm`ing it's socket so that systemd wouldn't socket-activate it)
   to be sure;

2) check `ip addr`, `iptables -L -v`, `iptables -L -v -t nat` and
   `iptables -L -v -t raw` on both vm and host;

3) fire up `tcpdump` on vm and on host and then try the problematic
   commands (in both generations);

4) try a different DNS server in vm;

5) try a different virtualized network driver (if possible);

6) try a different virtualization system.
