From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi-mysql: Fix linking issue
Date: Thu, 20 Jun 2019 13:04:37 +0000
Message-ID: <63547.c504017884@nixpkgs.nixlore.dev>
In-Reply-To: <63547@nixpkgs.nixlore.dev>
References: <63547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63547#issuecomment-504017884
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the linking not finding stuff through "some sane detection [method]" is fundamentally an [upstream issue in luarocks](https://github.com/luarocks/luarocks/issues/766).

Their reasoning regarding disallowing split-prefix headers/libs/etc. is reasonable in the normal distro case, but if you're interested maybe you could try making a luarocks PR to add a config option to allow it?
