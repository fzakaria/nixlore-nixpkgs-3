From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Fri, 10 Feb 2017 01:13:53 +0000
Message-ID: <21991.c278828990@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-278828990
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only difference from what I did was to fully stop both the service and the socket, remove the socket from the file system for good measure, then restart it and check it was recreated.  Something like
`
sudo systemctl stop pcscd.service
sudo systemctl stop pcscd.socket
sudo rm /var/run/pcscd/pcscd.comm
sudo systemctl start pcscd.socket
pkill gpg-agent
`

I can't remember how I restarted gpg-agent, however it is running as
`gpg-agent --homedir /home/user/.gnupg --use-standard-socket --daemon`

and in my sessions where it works, I have my environment as
`GPG_TTY=/dev/pts/1
jSSH_AUTH_SOCK=/run/user/1000/gnupg/S.gpg-agent.ssh
SSH_ASKPASS=/nix/store/b0yj3lgf2nivfwkyhzrw2zrgb0abqm28-ksshaskpass-5.8.4/bin/ksshaskpass
`
