From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: Fix regression from 29caa185a7e4aaa0d621a4f117f3e8f653261fda
Date: Fri, 30 Sep 2016 15:25:39 +0000
Message-ID: <19054.c250774103@nixpkgs.nixlore.dev>
In-Reply-To: <19054@nixpkgs.nixlore.dev>
References: <19054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19054#issuecomment-250774103
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is actually that `windowManager.default` is `none` if you don't set it explicitly. If you set `windowManager.default = "i3"` everything works as expected: `i3` and `xterm` are both started.

I don't know how this used to work in the past. I couldn't find any code that automatically sets `windowManager.default` based on the window managers that are enabled.
