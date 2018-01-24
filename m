From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samba: 4.6.11 -> 4.7.4
Date: Wed, 24 Jan 2018 00:37:47 +0000
Message-ID: <34085.c359980841@nixpkgs.nixlore.dev>
In-Reply-To: <34085@nixpkgs.nixlore.dev>
References: <34085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34085#issuecomment-359980841
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did it even work before?

No, it didn't. `acl` has been a build input of samba since the package was first added to nixpkgs.

ACL are a POSIX feature and darwin is only "mostly POSIX". However looking into the build system of `acl` darwin is at least handled so we could try to enable it ([currently](https://github.com/NixOS/nixpkgs/commit/40879a95ee017d45eb49d54ef9ca89651ea4ac39#diff-b638742180d93c1ff81afe06abd91dc0) its platforms are restricted to Linux) and see if it builds. Ideally it could be set to `platforms.unix`.
