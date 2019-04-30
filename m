From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: don't execute postBuild twice
Date: Tue, 30 Apr 2019 19:43:16 +0000
Message-ID: <60502.c488088653@nixpkgs.nixlore.dev>
In-Reply-To: <60502@nixpkgs.nixlore.dev>
References: <60502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60502#issuecomment-488088653
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's happening via `basicEnv`, which gets passed the `args` containing `postBuild`. So if we instead call it via `basicEnv = (callPackage ../bundled-common {}) (removeAttrs args [ "postBuild" ]);` we don't get a double execution. 
I'm not 100% sure what the original intent was, but I know that at least for the `homesick`, the double `postBuild` resulted in a double execution, messing a bit with the executable it was patching.
