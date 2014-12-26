From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: preserve $MODULE_DIR
Date: Fri, 26 Dec 2014 20:45:16 +0000
Message-ID: <5466.c68157393@nixpkgs.nixlore.dev>
In-Reply-To: <5466@nixpkgs.nixlore.dev>
References: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466#issuecomment-68157393
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I didn't think of that. sudo already preserves SSH_AUTH_SOCK, so I just assumed it would be OK to preserve environment variables like that.
> 
> Thinking...
> 
> If the user is allowed to use sudo in the first place, there is nothing stopping that user from running "sudo MODULE_DIR=/something/bad modprobe" anyway?
> 
> I think malicious environment variables are only dangerous when setuid binaries are involved, not with sudo.

Well, sometimes sudo is granted to specific commands and it is used as
setuid is used in some other setups.

If some users have permissions to reconnect to WiFi, and the script 
loads WiFi driver unless it is already loaded, it can create 
a vulnerability.
