From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Structured patches
Date: Thu, 26 Apr 2018 08:22:28 +0000
Message-ID: <39392.c384555686@nixpkgs.nixlore.dev>
In-Reply-To: <39392@nixpkgs.nixlore.dev>
References: <39392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39392#issuecomment-384555686
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also please document does we use patch URLs:
- [ ] To the rolling `master` branch. So hash would give a clear error right away, if patch changed in it's upstream.
- [ ] To the git tag tree state of the project release, where patch stored. To do switches when current stable release of project happen. In theory switching through stable states of patch.
- [ ] To the commit of origin of the patch. So it would be fully static in our system. But then patch can be updated upstream, or even removed, but we would not notice anything. Until some project fails to build due to consequences of the old patch with an error that going to need troubleshooting.

I see this can be relevant for overrides, and also for Nix-related patches.

P.S.
I know that no one ever tracks changes/updates to patches. And old patches probably cause some percentage of problems in packages.
<del>I personally see, ideally, that we integrate a patch updates process (for some types of them, like upon stable upstream release of the project that stores patch) into the update bot.</del>
