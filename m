From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple lib output directories for llvm package
Date: Sat, 30 Dec 2017 00:12:49 +0000
Message-ID: <33127.c354515503@nixpkgs.nixlore.dev>
In-Reply-To: <33127@nixpkgs.nixlore.dev>
References: <33127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33127#issuecomment-354515503
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not return the correct path.

The separation of dynamic and static libraries /is/ a bit unconventional-- although I don't know of it causing problems for anyone.  Is it causing problems for you?

The solution of using `llvm-config --cmakedir` instead seems clean and I'd expect LDC folks consider it an improvement as long they don't need LLVM that's too old.  Even so it probably makes sense to 'try' it first anyway to accommodate custom paths (`LLVM_INSTALL_PACKAGE_DIR`)).
