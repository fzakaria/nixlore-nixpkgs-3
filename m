From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Thu, 16 Apr 2020 20:16:10 +0000
Message-ID: <85026.c614872113@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-614872113
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How to fix this code to enable build php-unit with extensions?

Well, the short answer is that I've never used `php-unit`, so I don't know.

The long answer is that it depends: I'm not sure if it's currently possible in any reasonable fashion - if it simply wraps the `php` binary, it shouldn't be too problematic, but it seems like it actually embeds PHP somehow, in which case it may require compiling PHP with all wanted extensions. Maybe you can enlighten me as to how `php-unit` works and how you would normally add extensions to it, and we can see if there are any fixes we can implement to improve the packaging of it.
