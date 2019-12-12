From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Thu, 12 Dec 2019 09:13:11 +0000
Message-ID: <75079.c564917914@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-564917914
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `tensorflow` pulls in `nvidia_x11` as a build input instead of locating it through the runtime symlink, which means you need to rebuild `tensorflow` for every kernel update and every new Nvidia driver release. Seems like a worse tradeoff to me.
