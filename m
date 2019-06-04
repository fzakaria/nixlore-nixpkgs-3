From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Tue, 04 Jun 2019 03:51:15 +0000
Message-ID: <29661.c498510117@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-498510117
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any idea what could provoke this ?

My general impression back when I was working on this is that the C/C++ compiler machinery looks in various places for include files, so if you have multiple options then one of them will take precedence, and if the one that takes precedence is messed up somehow it could break the build. FWIW the Nixpkgs manual describes the CC Wrapper setup hook as "convoluted" :P

I'm hoping that building `cling` with different options like you describe isn't necessary, since it's so time-consuming. I think my strategy (when I find time to work on this) will be to start with the version I successfully built, and experiment with launching it with different options until it can import/call C and C++ functions successfully. I think studying https://github.com/conda-forge/clangdev-feedstock/pull/45 and https://github.com/conda-forge/clangdev-feedstock/pull/46 might be helpful also.
