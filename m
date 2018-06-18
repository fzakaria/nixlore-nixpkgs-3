From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /dev/root is not created under some circumstances and prevents profile switching
Date: Mon, 18 Jun 2018 10:10:21 +0000
Message-ID: <32406.c398006714@nixpkgs.nixlore.dev>
In-Reply-To: <32406@nixpkgs.nixlore.dev>
References: <32406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32406#issuecomment-398006714
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I patched nixops and my VMs to create the symlink instead.
```
  boot.postBootCommands = ''
    ln -s /dev/sda1 /dev/root
  '';
```
I am not sure anymore what could be a clean patch. Closing this.
