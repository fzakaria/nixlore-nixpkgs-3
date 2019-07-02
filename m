From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: use skopeo on the right platform
Date: Tue, 02 Jul 2019 05:41:22 +0000
Message-ID: <63865.c507526564@nixpkgs.nixlore.dev>
In-Reply-To: <63865@nixpkgs.nixlore.dev>
References: <63865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63865#issuecomment-507526564
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp This is the reason for that error: https://github.com/NixOS/nixpkgs/commit/4a4561ce244c0cea1cb07fd02f176b11f094f570#diff-f5fad34a5e280fe300df690ac61dc673R122

It is deleting the VM drive before `qemu` exits, which makes it panic.
