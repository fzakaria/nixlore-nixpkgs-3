From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add libxcb to steamrt overrides
Date: Mon, 08 Oct 2018 23:09:33 +0000
Message-ID: <48084.c428007722@nixpkgs.nixlore.dev>
In-Reply-To: <48084@nixpkgs.nixlore.dev>
References: <48084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48084#issuecomment-428007722
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam was broken by 155e017390b0d75991cf1697adff7a9b86adae00.

I believe the problem was that libGLX (from /run/opengl-drivers-32) is built against libxcb 1.13, but an incompatible version was being loaded from steamrt.
