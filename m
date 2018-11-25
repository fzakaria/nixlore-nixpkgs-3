From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux kernel doesn't cross compile
Date: Sun, 25 Nov 2018 19:47:45 +0000
Message-ID: <50915.c441467171@nixpkgs.nixlore.dev>
In-Reply-To: <50915@nixpkgs.nixlore.dev>
References: <50915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50915#issuecomment-441467171
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't bisect it, but this is probably caused by #49417, which disallows references to native build inputs. The references are not new, that PR just causes them to be disallowed.

Note that the dev output is failing, and it contains lots of scripts that help build kernel modules and other software that uses kernel headers. When the kernel is cross compiled, we can probably expect that anything that depends on the dev output is also cross-compiled, so it makes sense that it would contain references to build packages.
