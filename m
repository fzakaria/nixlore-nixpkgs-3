From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pyqt5: make qtwebkit optional, disable by default
Date: Fri, 28 Dec 2018 08:20:39 +0000
Message-ID: <51846.c450315776@nixpkgs.nixlore.dev>
In-Reply-To: <51846@nixpkgs.nixlore.dev>
References: <51846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51846#issuecomment-450315776
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce a `pyqt5_without_qtwebkit` attribute and set `pyqt5 = pyqt5_without_qtwebkit;`. Applications that require qtwebkit, but have dependencies that use `pyqt5` without qtwebkit, can then override the Python package set.

Did you build all applications you've listed?

----

Actually, because there are no libraries depending on the qtwebkit version, that won't be necessary.
