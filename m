From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Mon, 25 Jul 2016 15:20:52 +0000
Message-ID: <15862.c234985562@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-234985562
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I've moved `httpConfig` to a second `http` block, causing that people using `httpConfig` and defining things will always override the default config with that, more cleaning up is on the way (regarding defaults).~~

The commit regarding httpConfig was based on the wrong premise that multiple `http` sections are allowed. I had seen that in apparently outdated docs, this now causes an error. I'll update with a correct version.
