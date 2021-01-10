From: "efim" <efim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-add doesn't work anymore
Date: Sun, 10 Jan 2021 11:39:27 +0000
Message-ID: <50455.c757461613@nixpkgs.nixlore.dev>
In-Reply-To: <50455@nixpkgs.nixlore.dev>
References: <50455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50455#issuecomment-757461613
X-GitHub-Login: efim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I understand this correctly: maybe this is correct behavior for new installations?
https://nixos.org/manual/nixos/stable/release-notes says: 
'The ssh-agent user service is not started by default anymore. Use programs.ssh.startAgent to enable it if needed. There is also a new programs.gnupg.agent module that creates a gpg-agent user service. It can also serve as a SSH agent if enableSSHSupport is set.'

And adding 'programs.gnupg.agent' and doing 'nixos-rebuild switch' would not start new service, since switch will only restart already configured services? (I think that was somewhere in the documentation)

So maybe initial /etc/nixos/configuration.nix would benefit from also adding 'programs.gnupg.agent = true;' under commented out setting for 'ssh'
