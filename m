From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Tortoisehg 3.7.1 and icon_path fix
Date: Wed, 02 Mar 2016 13:01:22 +0000
Message-ID: <13523.c191230124@nixpkgs.nixlore.dev>
In-Reply-To: <13523@nixpkgs.nixlore.dev>
References: <13523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13523#issuecomment-191230124
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you're at it, could you replace `pyPackages` with `pythonPackages`.
`pkgs.pyqt4` should not be in `pythonPath` but in `propagatedBuildInputs`, and neither should `qscintilla` and `iniparse` be . Only `mercurial` should probably stay there.

Also, please do not pass the whole `pkgs` but instead only the specific packages you need, like in this case `mercurial`.
