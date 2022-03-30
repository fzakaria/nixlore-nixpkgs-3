From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Wed, 30 Mar 2022 22:51:26 +0000
Message-ID: <35464.c1083715530@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-1083715530
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran in to this issue. For some reason gpg isn't finding the sockets in `XDG_RUNTIME_DIR`. For others that might find the same, this is what worked for me:

```bash
ln -t ~/.gnupg/ -s $XDG_RUNTIME_DIR/gnupg/S.gpg-agent
ln -t ~/.gnupg/ -s $XDG_RUNTIME_DIR/gnupg/S.gpg-agent.browser
ln -t ~/.gnupg/ -s $XDG_RUNTIME_DIR/gnupg/S.gpg-agent.extra
ln -t ~/.gnupg/ -s $XDG_RUNTIME_DIR/gnupg/S.gpg-agent.ssh
ln -t ~/.gnupg/ -s $XDG_RUNTIME_DIR/gnupg/S.scdaemon
```
