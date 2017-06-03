From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bcache: install udev rules outside initrd too
Date: Sat, 03 Jun 2017 17:13:03 +0000
Message-ID: <26344.c305988576@nixpkgs.nixlore.dev>
In-Reply-To: <26344@nixpkgs.nixlore.dev>
References: <26344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26344#issuecomment-305988576
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at 775f381a9e34abf502ad438ebce7258c5bae9643 it is clear the /bin/sh substitute rule was added for bcache. I think I'll close this PR and open a new one from my old branch: https://github.com/NixOS/nixpkgs/compare/master...bjornfor:bcache-udev-rules

And if the changes in the above branch does create a regression, it will be at build time (AFAICT), not runtime (when booting).
