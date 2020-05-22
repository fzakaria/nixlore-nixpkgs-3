From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: 1.8.5 -> 1.8.6
Date: Fri, 22 May 2020 08:56:47 +0000
Message-ID: <84968.c632581045@nixpkgs.nixlore.dev>
In-Reply-To: <84968@nixpkgs.nixlore.dev>
References: <84968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84968#issuecomment-632581045
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does 1.8.6pre2 works with 1.8.5 userland? Than we can make the module depending on the kernel version.

It _usually_ works out. It is, though, neither supported nor recommended by upstream. Given the significance of a working AFS, my comment above still applies. I would suggest marking it broken on 5.6 kernels until 1.8.6 is released. It would only disturb client updates and no pure server setups.

I know this is an nuisance and it is successfully haunting distribution maintainers since the first release of OpenAFS. Let's hope for kafs...
