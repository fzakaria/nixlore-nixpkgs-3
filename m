From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: Hardcode a second search class.
Date: Tue, 30 Jul 2019 18:49:58 +0000
Message-ID: <65584.c516546729@nixpkgs.nixlore.dev>
In-Reply-To: <65584@nixpkgs.nixlore.dev>
References: <65584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65584#issuecomment-516546729
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you need to account for `.so.2` and so on. And there's no need to use `extensions.sharedLibrary` here since `.dylib`s and `.dll`s are not ELF anyway.
