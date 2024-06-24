From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Mon, 24 Jun 2024 14:58:57 +0000
Message-ID: <18012.c2186785124@nixpkgs.nixlore.dev>
In-Reply-To: <18012@nixpkgs.nixlore.dev>
References: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-2186785124
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it somehow possible to use this via `system.replaceRuntimeDependencies` instead of an overlay to avoid large amounts of rebuilds? I wasnt able to get it working with a trivial attempt

It should be possible, but let's try adding a package option to the polkit module https://github.com/NixOS/nixpkgs/pull/322194
EDIT: it works so no need to overlay or replaceRuntimeDependencies
