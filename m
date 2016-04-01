From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ycmd fails to work with Atom you-complete-me plugin due to wrapper script
Date: Fri, 01 Apr 2016 12:02:22 +0000
Message-ID: <14349.c204368812@nixpkgs.nixlore.dev>
In-Reply-To: <14349@nixpkgs.nixlore.dev>
References: <14349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14349#issuecomment-204368812
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeWrapper` is used for a lot of packages, not just `ycmd`. Duplicating it in Python just for this issue doesn't make much sense I think.

Ideally, you-complete-me would just be calling the executable directly, instead of going through python. Windows however doesn't understand shebags, I guess that's why they're doing it this way.
