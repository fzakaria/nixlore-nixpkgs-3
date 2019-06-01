From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Consider using Apple's source release on darwin
Date: Sat, 01 Jun 2019 17:47:10 +0000
Message-ID: <62353.c497964499@nixpkgs.nixlore.dev>
In-Reply-To: <62353@nixpkgs.nixlore.dev>
References: <62353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62353#issuecomment-497964499
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn’t have two versions of openssh otherwise it would be much harder to keep up with security patches and stuff. But we can patch it like macports does:

https://github.com/macports/macports-ports/blob/master/net/openssh/files/0002-Apple-keychain-integration-other-changes.patch

I think making it default is reasonable though, macOS users would expect it to be available even if it won’t work on other versions.
