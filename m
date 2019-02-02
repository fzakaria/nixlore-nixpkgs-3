From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Sat, 02 Feb 2019 16:54:12 +0000
Message-ID: <53672.c459980309@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-459980309
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like they're enforcing the limit that was supposed to already be applied?

https://github.com/pypa/pip/issues/1773#issue-32376582

And indeed looking at our headers I'm seeing:

```
/* sizeof(linux_binprm->buf) */
#define BINPRM_BUF_SIZE 128
```

Scrolling to the end it looks like this is getting attention elsewhere recently as well,
likely others encountering same?

I think the commit linked previously is indeed responsible-- or certainly rather relevant (see the commit message!).

Not sure where this leaves us.... :/
