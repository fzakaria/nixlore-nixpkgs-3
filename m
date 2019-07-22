From: "tqbl" <tqbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable: unable to use plugin syntax files
Date: Mon, 22 Jul 2019 21:31:04 +0000
Message-ID: <39364.c513962691@nixpkgs.nixlore.dev>
In-Reply-To: <39364@nixpkgs.nixlore.dev>
References: <39364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39364#issuecomment-513962691
X-GitHub-Login: tqbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too familiar with the internals of these package managers, but, looking at vim-plug, it does quite a bit to ensure that the user-specified plugins are loaded correctly. The take-away is that it's modifying the runtimepath directly. If you want to go that route, akavel's solution (https://github.com/NixOS/nixpkgs/issues/39364#issuecomment-425536054) is nice and simple.
