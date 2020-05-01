From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git man page references files that do not exist
Date: Fri, 01 May 2020 19:18:52 +0000
Message-ID: <86022.c622525268@nixpkgs.nixlore.dev>
In-Reply-To: <86022@nixpkgs.nixlore.dev>
References: <86022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86022#issuecomment-622525268
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's because we don't `make install-html`:

https://github.com/git/git/blob/d61d20c9b413225793f8a0b491bbbec61c184e26/Documentation/Makefile#L267-L268

Here:

https://github.com/NixOS/nixpkgs/blob/eeb4e522b5d25408faab02c79a34ead8228531c9/pkgs/applications/version-management/git-and-tools/git/default.nix#L236-L238

Though it's a bit unpleasing that these files are referenced and we don't ship them, I'm not up to `make install-html` as that increases the closure size for not good enough reason IMO. Perhaps we should `sed` these links to upstream's http links? Or perhaps add another `withHtmlDocs` flag?
