From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 05:15:38 +0000
Message-ID: <53599.c452178341@nixpkgs.nixlore.dev>
In-Reply-To: <53599@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#issuecomment-452178341
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because `pytestrunner` is only needed for the setup script and `nativeBuildInputs` are usually for stuff  you need to run as part of the build.

Though I should probably move `pytest` to `checkInputs` which only get added to `buildInputs` when `doCheck = true;`.
