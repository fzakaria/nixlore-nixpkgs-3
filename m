From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mlton: refactor and adds mlton20180207Binary mlton20180207 mltonHEAD
Date: Thu, 11 Oct 2018 17:47:54 +0000
Message-ID: <44386.c429053188@nixpkgs.nixlore.dev>
In-Reply-To: <44386@nixpkgs.nixlore.dev>
References: <44386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44386#issuecomment-429053188
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you still working on fixing this? The /usr/bin/env bash lines should be able to be fixed by the same
`find . -type f | grep -v -e '\.tgz''$' | xargs sed -i "s@/usr/bin/env bash@$(type -p bash)@"` line that was in the older version. For the timeout, do you think it would be a good idea to skip tests? Or is anyone aware of a way to set the timeout higher?
