From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: fix crashes by bundling tevent
Date: Thu, 29 Sep 2016 18:44:17 +0000
Message-ID: <19062.c250555642@nixpkgs.nixlore.dev>
In-Reply-To: <19062@nixpkgs.nixlore.dev>
References: <19062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19062#issuecomment-250555642
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should use _all_ the bundled libraries? Otherwise I'm concerned that Samba will have two versions of `tevent` in its RPATH (since `ldb` also depends on `tevent`).
