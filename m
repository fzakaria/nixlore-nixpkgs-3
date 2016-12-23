From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: update service units from upstream
Date: Fri, 23 Dec 2016 06:04:30 +0000
Message-ID: <21326.c268944816@nixpkgs.nixlore.dev>
In-Reply-To: <21326@nixpkgs.nixlore.dev>
References: <21326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21326#issuecomment-268944816
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of #21303 was not to start Docker and all containers on boot, but to work around the fact that socketActivation breaks container networking (#11478). The enableOnBoot seems very redundant, what exactly happens when I set `enableOnBoot = true` AND `socketActivation = true`? I think we should just default socketActivation to false and if someone really really wants it, they can enable it.
