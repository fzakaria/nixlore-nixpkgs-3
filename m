From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to add options for configuring the IO scheduler for NixOS
Date: Tue, 15 Dec 2020 04:11:43 +0000
Message-ID: <57577.c745039862@nixpkgs.nixlore.dev>
In-Reply-To: <57577@nixpkgs.nixlore.dev>
References: <57577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57577#issuecomment-745039862
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Linux 5.0, this should now be set to use `none` rather than `noop`. The `none` is the equivalent of `noop`, as there's no more `noop`.

This is quite important for using ZFS to prevent using other IO schedulers with ZFS.

When ZFS is given the full disk it would originally set it to `noop` automatically. But now apparently it doesn't work given that `noop` doesn't exist on Linux 5.0.
