From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rspamd: sockets for socketActivation are not always correctly ordered
Date: Thu, 27 Sep 2018 21:53:52 +0000
Message-ID: <47421.c425255273@nixpkgs.nixlore.dev>
In-Reply-To: <47421@nixpkgs.nixlore.dev>
References: <47421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47421#issuecomment-425255273
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doesn't matter. When gathering the sockets here: https://github.com/systemd/systemd/blob/master/src/core/service.c#L1225
They iterate the hash where ordering is based on the hash value of the unit not insertion order.
