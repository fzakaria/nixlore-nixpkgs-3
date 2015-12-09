From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Wed, 09 Dec 2015 06:00:44 +0000
Message-ID: <10421.c163119788@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-163119788
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, good.  So, still on release-15.09, adding shared_mime_info to XDG_DATA_DIRS via a wrapper fixes this bug's original issue of needing it to be installed.

```
# add makeWrapper to argument list...
buildInputs = [ ... makeWrapper ];
postInstall = ''
  wrapProgram $out/bin/claws-mail --prefix XDG_DATA_DIRS : ${shared_mime_info}/share
  ...existing stuff...
'';
```

I'm building master currently to check the state of things there, but this seems like a good fix for now, although I don't know why it works.  If this works for you, @wedens, I'll create a PR.

(edit: forgot to mention makeWrapper in changes.)
