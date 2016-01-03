From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: fix evaluation
Date: Sun, 03 Jan 2016 08:09:16 +0000
Message-ID: <12100.c168476235@nixpkgs.nixlore.dev>
In-Reply-To: <12100@nixpkgs.nixlore.dev>
References: <12100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12100#issuecomment-168476235
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at it again, i think this build would be much easier if we split it into 4-5 separate builds (for qt/gtk/core/cli/plugins) with defined dependencies on each other like the avidemux modularization suggests.
We could use the "bootstrap.bash" as a template and recreate it as a nix expression.
That would give the user more choices and hopefully would support a kind of "genericBuild" support.
