From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Socket activated SSHD shows error in journalctl early at boot
Date: Thu, 17 Jul 2014 03:05:10 +0000
Message-ID: <3279.c49253783@nixpkgs.nixlore.dev>
In-Reply-To: <3279@nixpkgs.nixlore.dev>
References: <3279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3279#issuecomment-49253783
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spoke to someone on the systemd mailing list, they said:

```
sshd chooses to exit with a failure code in this case. What we should really
do is add SuccessExitStatus= setting to the sshd@.service and ignore that
code. Is it some specific value?
```

Then:

```
That looks like -1, but whatever. Does it work if 
you add SuccessExitStatus=255?
```

How would I change the SuccessExitStatus for the sshd@.service inside Nix? I can't change it manually, is there some declarative nix expression for this?
