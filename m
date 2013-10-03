From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Thu, 03 Oct 2013 19:22:32 +0000
Message-ID: <834.c25650048@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-25650048
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy , yes, you are right -- that is the problem. Python27Full comes with an additional `f2py2.7` on my system, because I have `numpy` overridden into the full expression. Python26 doesn't have that, hence the failure. Your fix sounds right, though. If `bin` is a symlink, then we can just delete it and replace it with an empty directory. If `bin` is a real directory, then we replace each individual executable with a wrapper script.

If you have such a patch already, please commit it!
