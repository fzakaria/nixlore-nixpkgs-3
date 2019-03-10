From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: 0.4.1 -> 0.4.3, new features and plugin
Date: Sun, 10 Mar 2019 20:51:42 +0000
Message-ID: <57291.c471343235@nixpkgs.nixlore.dev>
In-Reply-To: <57291@nixpkgs.nixlore.dev>
References: <57291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57291#issuecomment-471343235
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`seccomp` allows Zathura to declare what system calls it might use, so that vulnerabilities in file format parsing become harder to exploit. I guess running `xdg-open` is close enough to «arbitrary execve» which is close enough to «arbitrary code execution», so the `seccomp` policy blocks it…
