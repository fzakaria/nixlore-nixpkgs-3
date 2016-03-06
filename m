From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document policy on `config` options
Date: Sun, 06 Mar 2016 08:54:28 +0000
Message-ID: <12596.c192839017@nixpkgs.nixlore.dev>
In-Reply-To: <12596@nixpkgs.nixlore.dev>
References: <12596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12596#issuecomment-192839017
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using nixpkgs config is akin to introducing global variables (set by an env variable), which is very bad in my opinion, because it destroys reproducability.

The user can already override whatever he wants with `packageOverrides`, in a general manner. Config affecting a huge number of packages  (e.g. compiling with and without pulseaudio support) might be a different matter.
