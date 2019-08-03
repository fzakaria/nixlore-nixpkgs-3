From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CadQuery, CQ-editor and cqparts
Date: Sat, 03 Aug 2019 05:58:24 +0000
Message-ID: <65830.c517897629@nixpkgs.nixlore.dev>
In-Reply-To: <65830@nixpkgs.nixlore.dev>
References: <65830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65830#issuecomment-517897629
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So pyqtgraph in [NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/) currently depends upon pyqt4: https://github.com/NixOS/nixpkgs/blob/caa9018846045cfacc5682216e0d2c374e1505c1/pkgs/development/python-modules/pyqtgraph/default.nix

[From their page](https://github.com/pyqtgraph/pyqtgraph#qt-bindings-test-matrix), pyqtgraph can use a heap of different bindings and pyside2 works with the most versions of Python.

I feel like I would have less issues if pyqtgraph used pyqt5, like the other dependencies. Should I just override it with a `let ... in` in the cq-editor expression, or should the nixpkgs' pyqt5 expression be changed in some way to allow different QT bindings? 

Or do I not know enough about Python QT bindings, and it's not an issue to have pyqt4 and pyqt5 both being used in the same Python app?
