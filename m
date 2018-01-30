From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos tests fails depending on its name
Date: Tue, 30 Jan 2018 21:32:54 +0000
Message-ID: <34393.c361741445@nixpkgs.nixlore.dev>
In-Reply-To: <34393@nixpkgs.nixlore.dev>
References: <34393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34393#issuecomment-361741445
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the culprit is here: 
```
machine# qemu-system-x86_64: -monitor unix:./monitor: Failed to connect socket ./monitor: No such file or directory
```

However, something strange is going on with your setup. It appears to be building in /tmp despite your nix-info claiming that you have `nix.useSandbox = true;`. Are you sure that's set correctly? I believe the builder path should in that case be `/build/...` and I think the problem is related somehow as I can only reproduce it by disabling the sandbox.
