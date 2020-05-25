From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Mon, 25 May 2020 21:58:51 +0000
Message-ID: <88434.c633727008@nixpkgs.nixlore.dev>
In-Reply-To: <88434@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#issuecomment-633727008
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I force-pushed a commit with the requested changes:

 - removing `reloadIfChanged`
 - adding a comment to justify the symlink
 - changing the test to only verify that the proxy is still answering after a reload

I had to add a delay in the reload test, to ensure that the test request is handled by the new workers (haproxy took ~300ms to reload on my machine).
