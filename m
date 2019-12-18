From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
Date: Wed, 18 Dec 2019 22:27:23 +0000
Message-ID: <41651.c567240977@nixpkgs.nixlore.dev>
In-Reply-To: <41651@nixpkgs.nixlore.dev>
References: <41651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41651#issuecomment-567240977
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this same error when I by accident added my ssh private key to the sandbox (file permission 600)...

I'd assume this should be a bug then? As the only way to recover that I know of is, booting into a previous generation.

Setting the file permission to 777 temporarily, still results in the same error.
