From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CLion uses wrong JDK
Date: Fri, 22 Sep 2017 09:15:40 +0000
Message-ID: <29645.c331395650@nixpkgs.nixlore.dev>
In-Reply-To: <29645@nixpkgs.nixlore.dev>
References: <29645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29645#issuecomment-331395650
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quick fix here is to use `wrapProgram` inside the already added `postFixup` for CLion. You need to know that `wrapProgram` can wrap any executable and set environment vars for it. Since env vars are passed downward it is ok to wrap a wrapper but the inner most env is the one that will be eventually used. This isn't a problem here since `CL_JDK` hasn't been defined yet. This is done in 4e12dbb09247e9e547a7a62649071bae43ad74ee
