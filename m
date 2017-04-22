From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing pager in pure env: git fails
Date: Sat, 22 Apr 2017 05:52:15 +0000
Message-ID: <20997.c296350208@nixpkgs.nixlore.dev>
In-Reply-To: <20997@nixpkgs.nixlore.dev>
References: <20997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20997#issuecomment-296350208
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's an open question whether $PAGER should be included/wrapped in drvs? I think it's probably best to leave them separate since it will lead to bloated closures. Another potential issue is $EDITOR which git will also expect.
