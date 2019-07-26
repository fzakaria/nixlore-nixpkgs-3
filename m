From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: use ssh-keysign from PATH
Date: Fri, 26 Jul 2019 11:51:54 +0000
Message-ID: <63585.c515422279@nixpkgs.nixlore.dev>
In-Reply-To: <63585@nixpkgs.nixlore.dev>
References: <63585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63585#issuecomment-515422279
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc 
> Could we instead pass this value in as an SSH configuration option, in the /etc/ssh/ssh_config file?

That would cause every unpatched OpenSSH to crash:
```
[root@platypus:/etc/ssh]# echo Foo bar >> ssh_config
[root@platypus:/etc/ssh]# ssh anywhere
/etc/ssh/ssh_config: line 15: Bad configuration option: foo
/etc/ssh/ssh_config: terminating, 1 bad configuration options
```
