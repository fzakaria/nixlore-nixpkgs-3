From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Thu, 04 Feb 2016 13:35:32 +0000
Message-ID: <8247.c179841472@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-179841472
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contrary to what the name of the PR implies, it does not kill `SSL_CERT_FILE`, just provide a default value. The only problem is that are a few programs (e.g. git, but apparently not curl) that don't respect `SSL_CERT_FILE` out of the box, so we may want to revert those parts of the PR.
