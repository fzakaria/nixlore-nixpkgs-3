From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Fri, 14 Oct 2016 14:22:00 +0000
Message-ID: <8247.c253814145@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-253814145
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the NIX_SSL_CERT_FILE is the best way to go.  The use case described above was just to outline the importance of communication, not to say that the idea is not good.

Using NIX_SSL_CERT_FILE globally on user isntalls fixes all the issues, but may conflict with former config, fixes and cruft. By explaining how it should work, people will adapt their config, and voilà.
I am conviced that it is impossible to make such a change transparently to the users. There will always be someone with a strange config. Just make the best decision for the future and advertise it.
Archlinux has a lot of breaking changes advertised on their main page for example.
