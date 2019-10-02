From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 02 Oct 2019 16:54:48 +0000
Message-ID: <65041.c537584237@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-537584237
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another options is to use `dontUseCmakeBuildDir = true;`. The main problem for a lot of python packages is that by default it will do a normal cmake work flow of `mkdir build; cd build; cmake ..`. But this will drop you into a directory in which setup.py isn't present.
