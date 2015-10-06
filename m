From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: add "extraBindMounts" option?
Date: Tue, 06 Oct 2015 12:35:30 +0000
Message-ID: <10204.c145843063@nixpkgs.nixlore.dev>
In-Reply-To: <10204@nixpkgs.nixlore.dev>
References: <10204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10204#issuecomment-145843063
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Format is `/mnt=test-mnt:/data` (mount `/mnt` to `/test-mnt`, mount `/data` to `/data`), also there's an extra array argument `extraBindMounts` to `userFHSEnv`. I've fixed `buildFHSUserEnv` to pass this argument in https://github.com/NixOS/nixpkgs/commit/61381fa4a2cb5007015baee9fbc9ca6d6d5797a4
