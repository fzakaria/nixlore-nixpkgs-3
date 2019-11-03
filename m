From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Sun, 03 Nov 2019 01:14:21 +0000
Message-ID: <72597.c549095697@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549095697
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that when `GNUPGHOME` environment variable is set (for example when I want to use `~/.local/share/gnupg` instead of it polluting my home directory) the socket path also changes, so the one registered by systemd will not be used.

https://github.com/gpg/gnupg/blob/c6702d77d936b3e9d91b34d8fdee9599ab94ee1b/common/homedir.c#L663-L666

What is worse, not even `GPG_AGENT_INFO=/run/user/$(id -u)/gnupg/S.gpg-agent:0:1` seems to have any effect. **Edit:** `GPG_AGENT_INFO` seems to have been removed in GNUPG 2.2.
