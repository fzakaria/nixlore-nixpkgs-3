From: "totten" <totten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mysql80: init at 8.0.17
Date: Tue, 06 Aug 2019 20:36:11 +0000
Message-ID: <65221.c518833714@nixpkgs.nixlore.dev>
In-Reply-To: <65221@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221#issuecomment-518833714
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for deciding to contribute to nixpkgs! It looks like 8.0.17 has been released so when you get a chance would you mind rewriting this PR to use the latest version please?

Alrighty, I've pushed up 585da7881ebe525ef1b6770f3ff093abc4683d05 to use 8.0.17.

There was one snag with 8.0.17 -- the mysql8 source tree includes a bundled copy of `mysqlrouter`, but this isn't building with Darwin and 8.0.17. (See commit message for details.) However, it's basically a new feature and distinct submodule (which wasn't in `mysql57`, `mysql56`, etc), so I suppose there's no major harm in skipping it for the moment?
