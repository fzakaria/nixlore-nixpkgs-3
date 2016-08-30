From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuid-wrapper activation: Approximate atomicity
Date: Tue, 30 Aug 2016 15:47:47 +0000
Message-ID: <18126.c243485333@nixpkgs.nixlore.dev>
In-Reply-To: <18126@nixpkgs.nixlore.dev>
References: <18126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18126#issuecomment-243485333
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fear this will need a migration path also:

```
...
dummy> chmod: cannot access '/var/setuid-wrappers-new/polkit-agent-helper-1': No such file or directory
dummy> chown: cannot access '/var/setuid-wrappers-new/polkit-agent-helper-1': No such file or directory
dummy> chmod: cannot access '/var/setuid-wrappers-new/polkit-agent-helper-1': No such file or directory
dummy> cp: cannot create regular file '/var/setuid-wrappers-new/unix_chkpwd': No such file or directory
dummy> /nix/store/7jcj13r1a9r14436z6lmimxr0lhqi3lg-nixos-system-dummy-16.09.git.612b1a6/activate: line 269: /var/setuid-wrappers-new/unix_chkpwd.real: No such file or directory
dummy> chmod: cannot access '/var/setuid-wrappers-new/unix_chkpwd': No such file or directory
dummy> chown: cannot access '/var/setuid-wrappers-new/unix_chkpwd': No such file or directory
dummy> chmod: cannot access '/var/setuid-wrappers-new/unix_chkpwd': No such file or directory
dummy> swapping /var/setuid-wrappers-new and /var/setuid-wrappers: No such file or directory
```
