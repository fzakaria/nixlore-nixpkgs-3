From: "marcinkuzminski" <marcinkuzminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues building python dm.xmlsec.binding
Date: Fri, 09 Nov 2018 11:57:19 +0000
Message-ID: <49905.c437338861@nixpkgs.nixlore.dev>
In-Reply-To: <49905@nixpkgs.nixlore.dev>
References: <49905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49905#issuecomment-437338861
X-GitHub-Login: marcinkuzminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, So it turns out it was a problem with lxml==3.7.X it prefixes the header files with `lxml.` prefix.
This was changed on release 4.0.0+

Bumping the lxml to the latest version resolves this issue.
