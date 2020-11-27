From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Fri, 27 Nov 2020 21:33:46 +0000
Message-ID: <35464.c734994367@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-734994367
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have the same issue?

```
$ gpg --full-gen-key
[...]
Change (N)ame, (C)omment, (E)mail or (O)kay/(Q)uit? o
We need to generate a lot of random bytes. It is a good idea to perform
some other action (type on the keyboard, move the mouse, utilize the
disks) during the prime generation; this gives the random number
generator a better chance to gain enough entropy.
gpg: agent_genkey failed: No pinentry
Key generation failed: No pinentry
```
gpg-connect-agent works, I think.
```
[cirno@berlin:~]$ gpg-connect-agent
>
```
Edit: gnupg enabled through programs.gnupg.agent.enable = true;
