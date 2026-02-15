From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Sun, 15 Feb 2026 14:23:08 +0000
Message-ID: <26722.c3904540417@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-3904540417
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this is a `simpledrm` problem. Plymouth refuses to use `simpledrm` devices for the first 8 seconds during boot, which can seem like plymouth isn't working. You can use `plymouth.use-simpledrm` in kernel params to force it to use that.
