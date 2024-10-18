From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Consider using Apple's source release on darwin
Date: Fri, 18 Oct 2024 05:19:19 +0000
Message-ID: <62353.c2421426683@nixpkgs.nixlore.dev>
In-Reply-To: <62353@nixpkgs.nixlore.dev>
References: <62353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62353#issuecomment-2421426683
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's helpful to anyone, I have found that running `/usr/bin/ssh` one time after reboot will start up the ssh-agent and use keys from your Keychain, and then Nix-provided SSH will be able to use keys from your Keychain without prompting for a password because the agent has already loaded them
