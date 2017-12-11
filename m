From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/vm: Use devtmpfs, not static device nodes
Date: Mon, 11 Dec 2017 18:48:07 +0000
Message-ID: <32390.c350819283@nixpkgs.nixlore.dev>
In-Reply-To: <32390@nixpkgs.nixlore.dev>
References: <32390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32390#issuecomment-350819283
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I expect the dynamic device node list to be a smaller pain, since you don't need to hunt down missing device nodes that applications assume are "always" there (like in 9f74cf3e1242e9e2c16d5b4f7a8c4b535ade38e0). And I don't need to figure out how to manually create the serial device node on AArch64 (which is `ttyAMA0` there).
