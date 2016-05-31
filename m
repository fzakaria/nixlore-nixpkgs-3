From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Tue, 31 May 2016 16:12:16 +0000
Message-ID: <15862.c222738774@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-222738774
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, so I'm a bit skeptical that we need all these defaults hard-coded in. This is less flexible than before and could be easily replicated by saving the common snippet in some "recommended config" string.

This is not policy everywhere, but IMO unless a setting needs to affect multiple components (e.g. set something in the config file _and_ change the port that systemd socket activates on) we should just let users set config file contents themselves.
