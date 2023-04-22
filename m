From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mount option x-systemd.makefs fails due to hardcoded path
Date: Sat, 22 Apr 2023 07:46:20 +0000
Message-ID: <41180.c1518550146@nixpkgs.nixlore.dev>
In-Reply-To: <41180@nixpkgs.nixlore.dev>
References: <41180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41180#issuecomment-1518550146
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, but this is not a hardcoded path in systemd, it's picking up from $PATH:

https://github.com/systemd/systemd/blob/750d9859c139e0fac9d29d3e3147a4367f0fc764/src/shared/mkfs-util.c#L502

Do we maybe not provide the necessary binaries?
