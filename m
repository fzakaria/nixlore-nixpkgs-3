From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: enable plugins by default
Date: Fri, 29 Sep 2017 09:03:10 +0000
Message-ID: <29145.c333072740@nixpkgs.nixlore.dev>
In-Reply-To: <29145@nixpkgs.nixlore.dev>
References: <29145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29145#issuecomment-333072740
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plugins bring unneeded dependencies. For example, php is unlikely to be installed without this change. If you really need this, please add `uwsgi-full` top-level derivation, or separate `uwsgi-python2`, `uwsgi-rack` etc. Only `cgi` seems a reasonable additional default.
