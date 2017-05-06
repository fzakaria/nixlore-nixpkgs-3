From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdajackretask (from alsaTools) segfaults
Date: Sat, 06 May 2017 17:59:56 +0000
Message-ID: <25558.c299656226@nixpkgs.nixlore.dev>
In-Reply-To: <25558@nixpkgs.nixlore.dev>
References: <25558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25558#issuecomment-299656226
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out recompiling the kernel with CONFIG_SND_HDA_RECONFIG set creates the missing files.
hdajackretask does not work like intended though, since it uses shell scripting and wants to perform operations that don't make sense on NixOS.
