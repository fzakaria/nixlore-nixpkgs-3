From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Mon, 05 Feb 2018 20:32:15 +0000
Message-ID: <24844.c363212207@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-363212207
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick n' dirty workaround for https://github.com/NixOS/nixpkgs/issues/327854, I wrote [a script](https://gist.github.com/ento/c4c27d917e5b673d8539e0144d8d1e19) that scans all ELF files in /nix/store and replaces their NEEDEDs with their absolute paths (if found under one of the RUNPATHs), and then found out that `nix-env -i` doesn't work (as in segfaults) when libc.so.6 is linked through an absolute path because of an internal check performed inside libc. I've [issued it in glibc's bug tracker](https://sourceware.org/bugzilla/show_bug.cgi?id=22787).
