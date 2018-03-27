From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotier module: add option to join network and open port
Date: Tue, 27 Mar 2018 23:18:39 +0000
Message-ID: <37949.c376706746@nixpkgs.nixlore.dev>
In-Reply-To: <37949@nixpkgs.nixlore.dev>
References: <37949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37949#issuecomment-376706746
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One alternative to using `zerotier-cli join` is to run `touch /var/lib/zerotier-one/networks.d/${cfg.joinNetwork}.conf` in `preStart`.

See https://github.com/zerotier/ZeroTierOne/issues/161 as well as the `zerotier-one` manpage under the "networks.d" section. It looks like this is a supported alternative.
