From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awf: init at 1.3.1
Date: Tue, 16 Aug 2016 21:55:48 +0000
Message-ID: <17751.c240252036@nixpkgs.nixlore.dev>
In-Reply-To: <17751@nixpkgs.nixlore.dev>
References: <17751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17751#issuecomment-240252036
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using head, tail and _wc -l_, you could insert `export GTK_DATA_PREFIX=\${GTK_DATA_PREFIX:=${config.system.path}}` to the wrapper's second line in the postFix.
That will default on GTK_DATA_PREFIX=${config.system.path} unless the user defines their own variable.

I think... :D
