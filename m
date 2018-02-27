From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium dead on release 17.09?
Date: Tue, 27 Feb 2018 05:51:22 +0000
Message-ID: <35296.c368755741@nixpkgs.nixlore.dev>
In-Reply-To: <35296@nixpkgs.nixlore.dev>
References: <35296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35296#issuecomment-368755741
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding it @bendlas! BTW, good job abstracting out fetching patch from GitHub. I would've just added git-review format-patch'ed version here.

To shame I don't know where to check status of Hydra build for this commit. Can someone guide me there?

> was that indexed by google, or did you grep commit messages?

I was looking at what's different about `mojo_bindings` target first in 64.x, then in master. I've noticed that these two lines are gone in master, went to `mojo/public/tools/bindings/mojom.gni` to see what they meant. It says there that these lines just cut out `mojo_platform_bindings` dependency, so I went to see if they have been dropped on purpose. Then I've just spent some time looking through commits to `third_party/WebKit/common/BUILD.gn` and found this one :-)
