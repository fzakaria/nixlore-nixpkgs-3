From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] *-wrapper; Switch from `infixSalt` to `suffixSalt`
Date: Fri, 22 May 2020 03:47:38 +0000
Message-ID: <86166.c632462726@nixpkgs.nixlore.dev>
In-Reply-To: <86166@nixpkgs.nixlore.dev>
References: <86166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86166#issuecomment-632462726
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 this PR broke `bind`, because its build system expects `BUILD_CC` to be set when cross compiling. Should we fix that by re-adding `BUILD_CC` to the cc-wrapper setup hook, or just by manually setting `BUILD_CC=$CC_FOR_BUILD` in the bind derivation?
