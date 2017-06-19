From: "miroi" <miroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-settings could not find the registry key file
Date: Mon, 19 Jun 2017 07:19:39 +0000
Message-ID: <17810.c309358770@nixpkgs.nixlore.dev>
In-Reply-To: <17810@nixpkgs.nixlore.dev>
References: <17810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17810#issuecomment-309358770
X-GitHub-Login: miroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I already fixed it - the reason was that nvidia card was asking to emulated graphics on remote server (via ssh -X), not on home server.

The solution was installing vncserver on card's host server and reach it's graphics via vncclient.

Nvidia packages from elrepo-nvidia are fine.
