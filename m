From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Mon, 22 Feb 2016 14:36:49 +0000
Message-ID: <13134.c187207519@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-187207519
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Yes, I've always had this problem, and I'm just now getting the time to troubleshoot it. I use the unstable channel at home, and the stable channel at work.

@iyzsong Ok, I think I understand now that I can add the `postBuild` to my package collection (called `all` in the documentation and `x` in your comment), if `shared_mime_info` is installed via that method. However, I don't understand the `systemPackages` version.

Let's say I have Thunar installed via `systemPackages`. Theoretically this should work already, since it depends on shared-mime-info. Since it doesn't, are you saying I should add `shared_mime_info` to `systemPackages` and the `postBuild` to `/etc/nixos/configuration.nix` in a similar manner to the `buildEnv`? I ask because I can find no documentation on `postBuild` being added alongside `systemPackages`...
