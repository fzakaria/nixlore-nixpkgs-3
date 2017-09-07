From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to choose which program is in PATH when 2 packages provide the same binary name?
Date: Thu, 07 Sep 2017 05:11:02 +0000
Message-ID: <29063.c327687664@nixpkgs.nixlore.dev>
In-Reply-To: <29063@nixpkgs.nixlore.dev>
References: <29063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29063#issuecomment-327687664
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By setting meta.priority, I think. Perhaps this works (untested):

...
(lib.hiPrio pkgs.parallel)
pkgs.moreutils
...
