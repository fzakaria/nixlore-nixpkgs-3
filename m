From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyqt5: fix sip dependency
Date: Fri, 21 Dec 2018 20:07:32 +0000
Message-ID: <52613.c449486514@nixpkgs.nixlore.dev>
In-Reply-To: <52613@nixpkgs.nixlore.dev>
References: <52613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52613#issuecomment-449486514
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if `--sip-module` needs to be applied conditionally to preserve compatibility for those who use `sip` without `pyqt5`. Also, perhaps, we should now move `sip` out of `pyqt5.propagatedBuildInputs` to just `pyqt5.buildInputs` so that `sip` can't clash with `pyqt5`. Also `sip` and `pyqt5` currently often go together in dependencies of other packages, we would probably need to eliminate those references to `sip` as well.
