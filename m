From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: add openssh to PATH
Date: Tue, 21 Jan 2020 17:48:37 +0000
Message-ID: <78107.c576799146@nixpkgs.nixlore.dev>
In-Reply-To: <78107@nixpkgs.nixlore.dev>
References: <78107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78107#issuecomment-576799146
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a program requires a dependency to work (in any use case), we as ```<nixpkgs>``` should ship it with that dependency.

If that dependency is too large, we can split it into different derivation (example that comes in mind is a server application with GUI support, such as bitcoin{,d}), but in case of morph the majority of use cases are going to use deploy anyway, so I feel it is okay to ship it with openssh as a dependency.
