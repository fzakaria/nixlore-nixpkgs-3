From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package sqliteman
Date: Wed, 19 Mar 2014 22:15:53 +0000
Message-ID: <1859.c38114141@nixpkgs.nixlore.dev>
In-Reply-To: <1859@nixpkgs.nixlore.dev>
References: <1859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1859#issuecomment-38114141
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jameshfisher Note that if you have `sqlite` as a `buildInput`, you can override `sqliteman` to be built without it by just passing `sqlite` as `null`. In general when the overhead isn't huge (and any nix system already has sqlite installed for nix itself), we tend toward defaulting toward having more features than less. But there's no real solid idiom on that. Do you want to merge as-is, or to add sqlite by default first?
