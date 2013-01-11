From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Platform fails to install on Mac OS X (thinks it's Linux)
Date: Fri, 11 Jan 2013 14:14:51 +0000
Message-ID: <255.c12145623@nixpkgs.nixlore.dev>
In-Reply-To: <255@nixpkgs.nixlore.dev>
References: <255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255#issuecomment-12145623
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is a known issue: we cannot compile packages on Darwin that require OpenGL, and the Haskell Platform does. This issue is probably easy to fix. My guess is that our OpenGL-related packages have unconditional dependencies on Linux-specific packages that Darwin cannot build (and doesn't need to build because the system provides OpenGL support already). Unfortunately, I don't have access to a Mac and cannot work on this problem. :-(
