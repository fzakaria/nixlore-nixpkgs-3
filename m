From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Enable configuring permissions of home dir
Date: Fri, 27 Dec 2019 09:14:33 +0000
Message-ID: <76552.c569228134@nixpkgs.nixlore.dev>
In-Reply-To: <76552@nixpkgs.nixlore.dev>
References: <76552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76552#issuecomment-569228134
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem is when `downloadDir` is changed and if transmission user can not create the new directory, the service fails to start. This is especially important if the destination directory is owned by root (for example `/home/mytransmission`). I have made some changes to address the issue on top of your commit: ~3f5e465~https://github.com/bb2020/nixpkgs/commit/c0cac417e4ad094dbd9a7ca2776d97b409722b8c
