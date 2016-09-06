From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-locatedb.service cannot create /var/cache
Date: Tue, 06 Sep 2016 07:27:36 +0000
Message-ID: <14132.c244870809@nixpkgs.nixlore.dev>
In-Reply-To: <14132@nixpkgs.nixlore.dev>
References: <14132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14132#issuecomment-244870809
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get the same error "read-only filesystem."

I suspect this is because the only service I have running that wants to create /var/cache is the one for updatedb, which still doesn't have write permissions to /var to do so. Manually creating /var/cache as root fixes the problem.
