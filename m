From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pysc2: init at 1.2
Date: Wed, 18 Oct 2017 21:21:53 +0000
Message-ID: <30552.rc145546948@nixpkgs.nixlore.dev>
In-Reply-To: <30552.rc145546427@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev> <30552.rc145546427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552#discussion_r145546948
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysc2/fix-setup-for-py3.patch b/pkgs/development/python-modules/pysc2/fix-setup-for-py3.patch
> @@ -0,0 +1,64 @@
> [...]
> ++]
> ++
> ++if sys.version_info[0] == 2:
> ++    requires.append('futures')
> ++
> ++if (sys.version_info[0] == 2
> ++        or (sys.version_info[0] == 3 and sys.version_info[1] < 4)):
> ++    requires.append('enum34')

i would like to eventually, but i have to do some legwork on the google contributors agreement before that's possible.
