From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] konsole: fix arrow keys
Date: Mon, 03 Dec 2018 14:41:10 +0000
Message-ID: <51412.c443732823@nixpkgs.nixlore.dev>
In-Reply-To: <51412@nixpkgs.nixlore.dev>
References: <51412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51412#issuecomment-443732823
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the right fix? If Konsole does indeed look in `XDG_DATA_DIRS` then it's just a matter of making sure all the relevant stuff gets linked into the profile, since that already goes in `XDG_DATA_DIRS`. But that's somewhat tricky, since currently we can only decide to link in subdirs of `share` in a module.
