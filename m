From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Thu, 31 Jan 2019 04:46:01 +0000
Message-ID: <54530.c459213653@nixpkgs.nixlore.dev>
In-Reply-To: <54530@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#issuecomment-459213653
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I fixed it. Basically patched it out so that it just calls `dvc daemon -q`. Interesting even though I didn't add its own store bin path to the PATH, it still works. Not sure if that's a fluke or designed. However this is annoying as subsequent commits will require fixes of that patch each time. It seems the Git patch is more stringent on its requirements, wouldn't a unified patch be more flexible? I don't know how to use it though.
