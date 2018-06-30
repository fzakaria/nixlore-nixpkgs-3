From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add option to use nix output hash as tag
Date: Sat, 30 Jun 2018 06:53:50 +0000
Message-ID: <42781.c401522213@nixpkgs.nixlore.dev>
In-Reply-To: <42781@nixpkgs.nixlore.dev>
References: <42781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42781#issuecomment-401522213
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this could become the default value of `tag`. We could set `tag ? null`, if `tag` is null then the tag is the output hash otherwise, the user can explicitly set a tag value, such as `latest`. This also reduces the number of arguments and simplifies documentation.
