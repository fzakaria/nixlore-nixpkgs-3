From: "denibertovic" <denibertovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bluepy: init at 1.3.0
Date: Mon, 27 Apr 2020 17:28:07 +0000
Message-ID: <86064.c620125107@nixpkgs.nixlore.dev>
In-Reply-To: <86064@nixpkgs.nixlore.dev>
References: <86064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86064#issuecomment-620125107
X-GitHub-Login: denibertovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind. There were two issues. One is importing  with "import btle" instead of "import bluepy". (I'm not sure why the bluepy docs have the wrong import listed). The other is that I had to pass `buildPythonPackage = python35Packages.buildPythonPackage;` to the `callPackage` call. Which is weird since I'm calling the callPackage from python3Packages.
