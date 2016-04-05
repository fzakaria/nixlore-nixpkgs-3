From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf now refuses to edit read-only files (was: Citrix Receiver fails to install on 16.03)
Date: Tue, 05 Apr 2016 12:06:21 +0000
Message-ID: <14440.c205771464@nixpkgs.nixlore.dev>
In-Reply-To: <14440@nixpkgs.nixlore.dev>
References: <14440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14440#issuecomment-205771464
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@darealshinji, thank you for fixing! Actually I'm wondering if maybe the current behavior isn't the sanest (not modifying read-only files actually seems like good behavior, unless some kind of `--force` flag is passed?).

Maybe we can address this at the call sites like I did by adding a `chmod` prior to touching the ELF binaries?

Curious what others think.
