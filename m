From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin packages get linked with two different copies of system framework, causing strange runtime errors
Date: Mon, 09 Jan 2017 10:41:16 +0000
Message-ID: <12346.c271254228@nixpkgs.nixlore.dev>
In-Reply-To: <12346@nixpkgs.nixlore.dev>
References: <12346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12346#issuecomment-271254228
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any ideas how one could try to approach this issue? I'd be willing to put in some work to fix this, but at the moment I am not really sure where to start with this.

I've tried to investigate a little bit and found for example that libraries like cairo or pango do load the system CF whereas atk for example seems to load the nix CF. And I found gtk2 ending up having both which seems to cause the segfaults.
