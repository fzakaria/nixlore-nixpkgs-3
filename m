From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Wed, 05 Dec 2018 16:55:39 +0000
Message-ID: <51551.c444559385@nixpkgs.nixlore.dev>
In-Reply-To: <51551@nixpkgs.nixlore.dev>
References: <51551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51551#issuecomment-444559385
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think served files should be mostly ok because they have to be already readable by `nginx:nginx`. There might be some users that have configuration included via nginx `include` directive that are not user-readable.
