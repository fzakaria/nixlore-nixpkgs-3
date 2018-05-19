From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils: Since Version 2.30 strip is broken
Date: Sat, 19 May 2018 10:01:52 +0000
Message-ID: <40397.c390394317@nixpkgs.nixlore.dev>
In-Reply-To: <40397@nixpkgs.nixlore.dev>
References: <40397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40397#issuecomment-390394317
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that strip is somehow broken with binutils 2.30. Disabling stripping in the dmd package with dontStrip = true works around the problem.
The problem will be further analyzed in https://sourceware.org/bugzilla/show_bug.cgi?id=23199
