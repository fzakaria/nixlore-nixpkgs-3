From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gogs: Non-NixOS installations need manual rewriting of git hooks on upgrade
Date: Wed, 04 Oct 2017 22:23:16 +0000
Message-ID: <30048.c334306813@nixpkgs.nixlore.dev>
In-Reply-To: <30048@nixpkgs.nixlore.dev>
References: <30048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30048#issuecomment-334306813
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be done in the wrapper, with care not to rewrite hooks when Gogs is called from the hooks. However, patching Gogs to always rewrite hooks when it starts the web server seems better.
