From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 15:24:44 +0000
Message-ID: <69088.c533182999@nixpkgs.nixlore.dev>
In-Reply-To: <69088@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#issuecomment-533182999
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `No module named 'PyQt5.QtWebEngineWidgets'` [...] any ideas?

It looks like the use of `wrapQtAppsHook` has become required since I first created this package and started using it locally (and I guess that a rebase just now has made the two clash). But I'm struggling to figure out exactly how it interacts with `buildPythonApplication`, so I'm not making any progress.
