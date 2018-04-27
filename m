From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandoc: 1.13.4 -> 1.14.3
Date: Fri, 27 Apr 2018 19:49:27 +0000
Message-ID: <38078.c385075869@nixpkgs.nixlore.dev>
In-Reply-To: <38078@nixpkgs.nixlore.dev>
References: <38078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38078#issuecomment-385075869
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the x86_64 failure locally, it's caused by an impure `env -i make` in `configure`.  There are some impure shebangs as well.  Guess this needs to be fixed manually.
