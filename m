From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paraview needs numpy for Python Calculator filter
Date: Tue, 20 Mar 2018 15:17:22 +0000
Message-ID: <37118.c374636315@nixpkgs.nixlore.dev>
In-Reply-To: <37118@nixpkgs.nixlore.dev>
References: <37118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37118#issuecomment-374636315
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason it does not work is that they link into the Python library, resolving symbolic links on the way. I see two possible solutions here:
- Add numpy to PYTHONPATH
- Don't use withPackages to create symbolic links, but actually copy the contents of the packages into a new expression. This is not nice.
