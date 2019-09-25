From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Last change in openSSH disables every public key type except DSA
Date: Wed, 25 Sep 2019 04:30:28 +0000
Message-ID: <13393.c534846475@nixpkgs.nixlore.dev>
In-Reply-To: <13393@nixpkgs.nixlore.dev>
References: <13393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13393#issuecomment-534846475
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is still an issue. I had to add

```
Host *
    HostKeyAlgorithms rsa-sha2-512,rsa-sha2-256,ssh-rsa,ssh-ed25519
```

to ~/.ssh/config as [suggested by a recent conversation](https://superuser.com/a/1485062/2259) to make IDEA able to talk to a Vagrant box. The relevant IDEA log line:

> net.schmizz.sshj.transport.TransportException: Unable to reach a settlement: [ssh-dss] and [ssh-rsa, rsa-sha2-512, rsa-sha2-256, ecdsa-sha2-nistp256, ssh-ed25519]
