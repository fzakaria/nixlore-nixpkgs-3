From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: use buildEnv to join mesa(noglu) and glu
Date: Thu, 28 Mar 2013 09:43:31 +0000
Message-ID: <405.c15576609@nixpkgs.nixlore.dev>
In-Reply-To: <405@nixpkgs.nixlore.dev>
References: <405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405#issuecomment-15576609
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c: It's possible that _dynamic_ binary cache is enough, I'm not sure. It's a bit deprecated, however, as it's said to need nontrivial computation on the server-side.

Using buildenv instead of the separate packages should change very little as only paths change, nothing else.

wine evaluation: do you have any idea how to add passthru attributes to buildEnv output? Another option is to take wine's libdrm from elsewhere.
