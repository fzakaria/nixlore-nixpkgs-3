From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pyqt5: make qtwebkit optional, disable by default
Date: Fri, 28 Dec 2018 04:24:36 +0000
Message-ID: <51846.c450287288@nixpkgs.nixlore.dev>
In-Reply-To: <51846@nixpkgs.nixlore.dev>
References: <51846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51846#issuecomment-450287288
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably should be fine to just use a `wrapProgram --prefix PYTHONPATH :` on applications using `pyqt5_with_webkit` instead of relying on `propagatedBuildInputs`. In this case there is no harm if some `pyqt5` app instead loads `pyqt5_with_webkit` by some chance.

@FRidh  Or you know a better way?
