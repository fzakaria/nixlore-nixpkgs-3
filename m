From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv: Create a setuid wrapper
Date: Sat, 24 Dec 2016 11:41:33 +0000
Message-ID: <21387.c269081058@nixpkgs.nixlore.dev>
In-Reply-To: <21387@nixpkgs.nixlore.dev>
References: <21387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21387#issuecomment-269081058
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Who ever wants to implement must be very clear about the consequence of writing setuid applications in general: `http://docstore.mik.ua/orelly/networking/puis/ch23_04.htm`
and about the consequence for mount namespaces in particular:
While this is safe in user namespaces:

```
CHROOTENV_EXTRA_BINDS=/tmp/shadow:/etc/shadow chroot-user.rb
```

It would become a privilege escalation when a setuid wrapper is used.
Having that said, I would stick to the current approach by default, if the running kernel support it.
