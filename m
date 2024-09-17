From: "jeslinmx" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passwordless (sshAgentAuth) sudo does not work
Date: Tue, 17 Sep 2024 19:00:37 +0000
Message-ID: <20088.c2356678791@nixpkgs.nixlore.dev>
In-Reply-To: <20088@nixpkgs.nixlore.dev>
References: <20088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20088#issuecomment-2356678791
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> ssh-add -L
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOt/JmiwxM1ob/1k+Jw9nyQkh3dB3IGRm34+9Zv97l58 jeslinmx@jeshua-fedora

> sudo printenv | grep SSH
[sudo] password for jeslinmx: 
SSH_AUTH_SOCK=/tmp/ssh-XXXX1YS1nJ/agent.63486
```

Hmm. Doesn't seem that we have a /var/log/auth.log on NixOS either to help with the troubleshooting, unless it's behind some option.
