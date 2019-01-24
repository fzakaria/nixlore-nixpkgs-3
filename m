From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: Access to file is not permitted
Date: Thu, 24 Jan 2019 21:09:14 +0000
Message-ID: <51309.c457357408@nixpkgs.nixlore.dev>
In-Reply-To: <51309@nixpkgs.nixlore.dev>
References: <51309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51309#issuecomment-457357408
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just took another look at this and it occurred to me that [because of this line](https://github.com/NixOS/nixpkgs/blob/0254ae4e80f9bf659430d2ec3e452ccb049ce2fb/nixos/modules/services/monitoring/netdata.nix#L23) the config file never gets populated with `"web files owner" = "root";` in the case of using the `configText` option, which I was. If those aren't set netdata checks the file permissions and gets something unexpected. So prefer using `config` instead, or set those options manually.

I think we can close this issue, but this behaviour is weird - it is netdata checking file permissions manually (for reasons I don't really understand), and it's not the case that the `netdata` user cannot read the files as demonstrated above.
