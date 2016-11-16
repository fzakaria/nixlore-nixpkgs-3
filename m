From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Wed, 16 Nov 2016 17:12:20 +0000
Message-ID: <16540.c261008304@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-261008304
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also not sure if you saw my comments on IRC, but I think I know what's wrong with adv_cmds and the various c++ issues we've been seeing. Basically our cc-wrapper looks for information about where to find libc++ from an environment variable, and `xcbuild` doesn't pass that variable (or related ones) through. I haven't had time to tinker with it, but I think that'll resolve a few issues we've been seeing.
