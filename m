From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: init at 2020.Q2.5
Date: Tue, 31 Mar 2020 10:02:19 +0000
Message-ID: <82305.c606525151@nixpkgs.nixlore.dev>
In-Reply-To: <82305@nixpkgs.nixlore.dev>
References: <82305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82305#issuecomment-606525151
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for all the testing!
You are right and I now see why. The repository that contains the repo manifest also is included in the repo: https://github.com/GPUOpen-Drivers/AMDVLK/blob/v-2020.Q1.3/default.xml#L16
But as it is hard to reference itself, it just references `master`, which of course changes everytime a new release gets pushed.

Possibilities to fix this are
1. Extend `fetchRepoProject` to support overriding fetched repositories with a fixed revision, this would allow us to pin the `AMDVLK` repository so the hash should not change anymore.
1. Convince upstream to do two commits for every release and reference the first commit in the `default.xml` so we can get reproducible builds.
1. Push our own `default.xml` file to nixpkgs which is based on the upstream one but contains a fixed hash for `AMDVLK`.

I think 3 is the easiest way to fix this. @ashkitten, what do you think?
