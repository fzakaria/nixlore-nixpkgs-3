From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.av: init at 0.2.4
Date: Sun, 06 Mar 2016 22:07:27 +0000
Message-ID: <13706.c193005385@nixpkgs.nixlore.dev>
In-Reply-To: <13706@nixpkgs.nixlore.dev>
References: <13706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13706#issuecomment-193005385
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm stumped. Everything builds fine for me. Anyway, I doubt that your PR is to blame for any breakage in its dependencies.

I do think you need to move `buildInputs` that are not strictly build-time dependencies into `propagatedBuildInputs`, otherwise packages that pull in python-av will fail with run-time import errors. Besides that, I think this can be merged, regardless of travis.
