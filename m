From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Wed, 09 May 2018 08:58:58 +0000
Message-ID: <39536.c387672116@nixpkgs.nixlore.dev>
In-Reply-To: <39536@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#issuecomment-387672116
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my specific scenario, the file is modified dynamically depending on network conditions. If a network pops up, it will create its own routing table alias in /etc/iproute2/rt_tables. So the file needs to be writable (ideally reset on boot), I don't think I can do this with pathsToLink.
