From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Sun, 09 Sep 2018 13:11:10 +0000
Message-ID: <37369.c419715048@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-419715048
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Sep 08, 2018 at 07:48:07PM -0700, Andrew Kelley wrote:
> This broke glfw and/or libepoxy, whichever one tries to find libGL.so.1. It also broke zsnes.
> 

Looks like following 5 lines need to be patched with full paths to
libglvnd libraries -- https://github.com/anholt/libepoxy/blob/master/src/dispatch_common.c#L192
(all other indirection/dispatching would be done there)
