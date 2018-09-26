From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Wed, 26 Sep 2018 14:00:18 +0000
Message-ID: <47159.c424726156@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-424726156
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a few commits:
 * update to 14.0.1
 * hardcoded path to the sudo wrapper (occ didn't work in some cases)
 * pinned to php 7.1, some apps require mcrypt which is removed in php 7.2 (see https://github.com/nextcloud/user_saml/issues/168)
 * added occ upgrade during setup to not force the user to click the prompt telling him to execute occ upgrade (implementation therefore now similar to other web apps)
