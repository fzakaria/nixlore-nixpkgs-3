From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use the kernels merge_config.sh instead of generate-config.pl
Date: Tue, 07 Dec 2021 18:47:37 +0000
Message-ID: <88073.c988180856@nixpkgs.nixlore.dev>
In-Reply-To: <88073@nixpkgs.nixlore.dev>
References: <88073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88073#issuecomment-988180856
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on this during OceanSprint and it's highly nontrivial, the issue being that `merge_config.sh` doesn't support the `autoModules` thing we use, which happens to be load-bearing.

Without autoModules nothing works and work is needed to refactor `commonConfig` to also enable all the dependencies for what it needs.
