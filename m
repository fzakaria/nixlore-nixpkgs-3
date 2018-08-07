From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journalctl advertises options it doesn't implement
Date: Tue, 07 Aug 2018 08:11:40 +0000
Message-ID: <44595.c410972640@nixpkgs.nixlore.dev>
In-Reply-To: <44595@nixpkgs.nixlore.dev>
References: <44595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44595#issuecomment-410972640
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That  should be reported upstream.

The feature is wrapped in `#ifdef`:

https://github.com/systemd/systemd/blob/6f663594bc5ee087cb15175cb691eaebcc45a0a1/src/journal/journalctl.c#L798-L817

but not in the help section:

https://github.com/systemd/systemd/blob/6f663594bc5ee087cb15175cb691eaebcc45a0a1/src/journal/journalctl.c#L322

There are already some conditional options in help so that should not be a problem:

https://github.com/systemd/systemd/blob/6f663594bc5ee087cb15175cb691eaebcc45a0a1/src/journal/journalctl.c#L368-L370

Could you open an issue at [systemd issue tracker](https://github.com/systemd/systemd/issues)?
