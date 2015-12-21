From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Mon, 21 Dec 2015 15:13:31 +0000
Message-ID: <11503.c166326955@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-166326955
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a simple hack, I would just concat all the source and documentation files, remove all the spaces and '\n's and grep for literal texts (transformed the same way) of all common licenses.

Hm, I can probably even do a little better. I think all the packages are required to have a `<package>.el` file. The license text will be in the comments of that file. For the description, I could take the first paragraph after `;;; Commentary:`. I could also load the description from the `package.el` interface, but it looks like it just takes the first paragraph of the commentary anyway. Unfortunately, `package.el` doesn't seem to have a notion of licensing, although most seem to be GPL-3.
