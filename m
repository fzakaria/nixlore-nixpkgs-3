From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Socket activated SSHD shows error in journalctl early at boot
Date: Thu, 17 Jul 2014 02:28:10 +0000
Message-ID: <3279.c49252098@nixpkgs.nixlore.dev>
In-Reply-To: <3279@nixpkgs.nixlore.dev>
References: <3279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3279#issuecomment-49252098
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, when I telnet, and run `systemctl status`, it now shows 2 ssh services failed.

```
 ೱ telnet 127.0.0.1 2222                                                                                                                   14-07-17 12:01:14
Trying 127.0.0.1...
Connected to 127.0.0.1.
Escape character is '^]'.
SSH-2.0-OpenSSH_6.6
dfgfgdfg
Protocol mismatch.
Connection closed by foreign host.
```

```
$ sudo systemctl status
● matrix-node
    State: degraded
     Jobs: 0 queued
   Failed: 2 units
    Since: Thu 2014-07-17 01:59:26 UTC; 24min ago
```

```
$ sudo systemctl
● sshd@0-10.0.2.15:22-10.0.2.2:50367.service                        loaded failed failed    SSH Daemon (10.0.2.2:50367)
  sshd@2-10.0.2.15:22-10.0.2.2:50423.service                        loaded active running   SSH Daemon (10.0.2.2:50423)
● sshd@3-10.0.2.15:22-10.0.2.2:51014.service                        loaded failed failed    SSH Daemon (10.0.2.2:51014)
```

I'm thinking this means:
1. Something is telnetting the VM as it is booting.
2. Why would SSH show up as a service failure, if it is the client's fault to connect with a mismatched protocol?

So perhaps is there a way to change it so that it's not a SSH failure just because a client fails in connecting?
