From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: fix php plugin build
Date: Fri, 02 Jun 2017 15:46:39 +0000
Message-ID: <26290.c305826388@nixpkgs.nixlore.dev>
In-Reply-To: <26290@nixpkgs.nixlore.dev>
References: <26290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26290#issuecomment-305826388
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the correct way would be: `[ php-embed ] ++ php-embed.nativeBuildInputs`. Can you test this out? As it is you are passing a nested list.
