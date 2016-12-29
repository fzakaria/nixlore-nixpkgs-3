From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: update service units from upstream
Date: Thu, 29 Dec 2016 02:47:48 +0000
Message-ID: <21326.c269574293@nixpkgs.nixlore.dev>
In-Reply-To: <21326@nixpkgs.nixlore.dev>
References: <21326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21326#issuecomment-269574293
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 

This change breaks existing configurations if `virtualisation.docker.socketActivation` is set without any instruction on what to do.
Consider to add a `mkRemovedOptionModule` or `mkRenamedOptionModule` entry for smoother upgrades.
