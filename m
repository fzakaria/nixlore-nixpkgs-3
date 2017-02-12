From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taskserver not updating it's config
Date: Sun, 12 Feb 2017 17:47:12 +0000
Message-ID: <22705.c279235039@nixpkgs.nixlore.dev>
In-Reply-To: <22705@nixpkgs.nixlore.dev>
References: <22705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22705#issuecomment-279235039
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw: Just symlinking the config file doesn't help as well, because if Taskserver writes its configuration file it strips out all include directives and it only consists of key/value pairs. So this is a problem in our current implementation as well, because the include directive only gets inserted once on init.
