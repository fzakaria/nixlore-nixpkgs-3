From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Point nix at curl 7.59.0
Date: Thu, 07 Jun 2018 08:44:34 +0000
Message-ID: <41452.c395342207@nixpkgs.nixlore.dev>
In-Reply-To: <41452@nixpkgs.nixlore.dev>
References: <41452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41452#issuecomment-395342207
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since curl with c-ares can't support nsswitch plugins (https://github.com/NixOS/nixpkgs/pull/41609#issuecomment-395275001), we can not enable c-ares by default. I propose that we just build Nix with curl with blocking resolver, as long as it does not support threaded resolver (#41619).
