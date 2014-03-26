From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wrap k3b with PATH to required tools
Date: Wed, 26 Mar 2014 20:55:13 +0000
Message-ID: <2039.c38738288@nixpkgs.nixlore.dev>
In-Reply-To: <2039@nixpkgs.nixlore.dev>
References: <2039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2039#issuecomment-38738288
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, some of these programs (cdrdao, wodim, and growisofs) need to be setuid root to ensure they get real-time scheduling. On NixOS we have setuid wrappers for those enabled by default, which come first in $PATH. So adding them here won't actually work.
