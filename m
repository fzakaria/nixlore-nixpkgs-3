From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: gobject-introspection: Support cross
Date: Thu, 21 May 2020 02:24:26 +0000
Message-ID: <88222.c631839772@nixpkgs.nixlore.dev>
In-Reply-To: <88222@nixpkgs.nixlore.dev>
References: <88222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88222#issuecomment-631839772
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do all dependents of gobject-introspection need exe_wrapper?

When cross compiling nixos, I ended up having to disable gobject-introspection, vala, and gtk-docs. It ends up working pretty well, since you're already building everything from scratch, and I've never encountered a point where I need any of the 3 (https://github.com/matthewbauer/nixpkgs/commit/f33e8c3d6e1c7494755868862e26e3809a394479). Annoyingly there are a few things that you have to patch to disable introspection correctly.
