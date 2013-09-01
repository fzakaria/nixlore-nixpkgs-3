From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium is not adequately sandboxed on Linux 3.4
Date: Sun, 01 Sep 2013 12:42:27 +0000
Message-ID: <895.c23624165@nixpkgs.nixlore.dev>
In-Reply-To: <895@nixpkgs.nixlore.dev>
References: <895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/895#issuecomment-23624165
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if you have XFS enabled or as module in the kernel config, you simply cannot activate `CONFIG_USER_NS` (depends on `CONFIG_UIDGID_CONVERTED` which in turn depends on `CONFIG_XFS_FS = n`).

The hackery on the sandbox path is just for the userns-sandbox, which obviously shouldn't be setuid. But my appreach would be that the userns-sandbox just attempts to start the SUID sandbox wrapper if the cloning should fail. We could also getenv() something like `CHROMIUM_SANDBOX_BINARY` to find the correct path if we are on non-NixOS.

**edit:** A downside of the wrapper approach would be that we need to have the sandbox in the system profile.
