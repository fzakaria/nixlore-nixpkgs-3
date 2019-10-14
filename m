From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Various software refuses to bind to it's listenaddress
Date: Mon, 14 Oct 2019 09:50:35 +0000
Message-ID: <71106.c541584463@nixpkgs.nixlore.dev>
In-Reply-To: <71106@nixpkgs.nixlore.dev>
References: <71106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71106#issuecomment-541584463
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you running any large server workloads on this box? First thing I was thining of is that perhaps your file descriptor pool is exhausted?

Nope, one of the machines is my laptop with few services.

> Could you show the output of $ strace zola serve (Or any other cli tool that tries to bind to a port?)
I want to know what syscall is failing and with what error code

Sure! [trace.txt](https://github.com/NixOS/nixpkgs/files/3723876/trace.txt)

At least for `zola serve`, the `systemctl suspend` seems to be a reliable  way to reproduce this behavior.
