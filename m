From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Tue, 17 Jul 2018 19:39:10 +0000
Message-ID: <43308.c405702914@nixpkgs.nixlore.dev>
In-Reply-To: <43308@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#issuecomment-405702914
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but the folder hydron uses to import only exists once it has started, so the chance of the once file technique actually working as intended is rather small, since it probably always exists once the user actually imports files. And when the user later adds his own directories with importPaths, they won't get imported via `import; fetch` (the fast way?) because the once file already exists.
