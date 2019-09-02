From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Mon, 02 Sep 2019 11:00:35 +0000
Message-ID: <60219.c527105326@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-527105326
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Entirely out of curiosity: what directory are you using, and will symlinks not solve your problem?
2. If `tmpfiles.d` is not explicitly told who ownsa directory it will assign `root` as the owner. This includes parent directories of the directory you specify. Under certain permission schemes `tmpfiles.d` decides this is not safe (the right choice) and throws the error/warning. See https://github.com/NixOS/nixpkgs/pull/67888 for concrete example.

I'm happy to hear the what and why of your custom directory to change my opinion, but as it currently stands if symlinks would do the job I continue to agree with the decision to remove the directory option.
