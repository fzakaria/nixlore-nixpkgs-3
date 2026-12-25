From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdigidoc: 4.9.1 -> 4.11.2
Date: Fri, 25 Dec 2026 19:08:43 +0000
Message-ID: <606852.c8074218964@nixpkgs.nixlore.dev>
In-Reply-To: <606852@nixpkgs.nixlore.dev>
References: <606852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606852#issuecomment-8074218964
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out, the issue was a switch from `config.rsa` and `config.pub` to `config.ecc` and `config.ecpub` not mentioned anywhere in the release notes, causing qdigidoc to reject the `config.json` we ship.

I can now successfully sign without custom pinning, and SmartID now also works again.
