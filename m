From: "ftpman" <ftpman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode cpptools extensions not working
Date: Fri, 20 Apr 2018 02:45:44 +0000
Message-ID: <35088.c382952219@nixpkgs.nixlore.dev>
In-Reply-To: <35088@nixpkgs.nixlore.dev>
References: <35088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35088#issuecomment-382952219
X-GitHub-Login: ftpman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem on Raspbian Desktop and, I solved it by installing AMD64 version of libc (`sudo apt-get install libc6-dev:amd64`), because `uname -r` returned 4.9.0-4-amd64, but `libc` was i386, VS Code was i386 and cpptools extension is amd64.

Before I only had /lib/ld-linux.so.2 and now I have /lib64/ld-linux-x85-64.so.2
