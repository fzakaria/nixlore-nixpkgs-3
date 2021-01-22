From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Fri, 22 Jan 2021 01:32:54 +0000
Message-ID: <83479.c765053240@nixpkgs.nixlore.dev>
In-Reply-To: <83479@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#issuecomment-765053240
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matt-snider I'll trust your judgement on this one - either way you see fit. Aside from the merge conflict I think this is ready to merge :+1:

*Possible* **future** PRs against this module include:
- add `systemd` hardening options from the [upstream unit](https://github.com/etesync/etesync-dav/blob/9ebfdd588f36d5eb3a49e9397ed5a192bcb07cc7/examples/systemd-sandbox/etesync-dav%40.service#L43-L63)
- utilize [`LoadCredential`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#LoadCredential=ID:PATH) to avoid the need for an `ExecStartPre`, as well as having key files with secure permissions

Thanks for your work (and patience!) on this.
