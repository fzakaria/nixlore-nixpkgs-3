From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils needs patching for `bdist_rpm` to work
Date: Tue, 14 Apr 2020 16:20:10 +0000
Message-ID: <85204.c613540047@nixpkgs.nixlore.dev>
In-Reply-To: <85204@nixpkgs.nixlore.dev>
References: <85204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85204#issuecomment-613540047
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3 is nowadays used for bootstrapping, however, at that point `fetchpatch` is not available yet. Thus, for bootstrapping (see `python3Minimal`) that `hasDistutilsCxxPatch` needs to be disabled.
