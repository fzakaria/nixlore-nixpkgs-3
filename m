From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.10.0 -> 2.0.0
Date: Wed, 22 Apr 2020 15:29:17 +0000
Message-ID: <85700.c617850406@nixpkgs.nixlore.dev>
In-Reply-To: <85700@nixpkgs.nixlore.dev>
References: <85700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85700#issuecomment-617850406
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding would make sense only if texlab wanted a configuration file with absolute paths to to latexmk and so on before compilation. Providing latex by PATH is
* simpler in the nix code
* respects nix-shell with custom texlive
* simpler for the user in the shell because more intuitive
Also note that you are providing optional dependencies here. An unwrapped texlab is perfectly functional as automated build is off by default.
