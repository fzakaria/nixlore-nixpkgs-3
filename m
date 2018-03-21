From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Wed, 21 Mar 2018 09:11:35 +0000
Message-ID: <37316.c374873096@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-374873096
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It indeed used to be hardcoded in QtWebEngine - however, [I added a patch to Qt 5.10](https://codereview.qt-project.org/#/c/201422/) to add a `QTWEBENGINE_DICTIONARIES_PATH` environment variable. I haven't had the time to update qutebrowser accordingly yet, though.

So, as soon as NixOS updates to Qt >= 5.10, you should be able to set that to a custom path - until then, I don't think there's anything you can do.
