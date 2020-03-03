From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Tue, 03 Mar 2020 20:45:48 +0000
Message-ID: <80812.c594159740@nixpkgs.nixlore.dev>
In-Reply-To: <80812@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#issuecomment-594159740
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How should I construct the inputs in such a way...

connman calls these binaries by their absolute store paths. So, for private use, you could pass wrapper binaries to the build that call the main binary in PATH. (Drop me a mail if you need more help here.)

But this is inappropriate for `nixpkgs` where all dependencies should be made explicit.
