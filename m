From: "winterdeaf" <winterdeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 6.0.14 -> 6.1.4
Date: Sat, 14 Mar 2020 18:14:52 +0000
Message-ID: <82479.c599113857@nixpkgs.nixlore.dev>
In-Reply-To: <82479@nixpkgs.nixlore.dev>
References: <82479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82479#issuecomment-599113857
X-GitHub-Login: winterdeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the merge! I guess #24512 can be closed. It is still relevant in the sense that we still have a problem with shell script wrappers and setuid programs, and I don't know whether this is documented elsewhere. The workaround for virtualbox is a patch that makes it look for setuid wrappers in `/var/run/wrappers`, but this can be hard to maintain in the case vbox devs make significant changes to their codebase.
