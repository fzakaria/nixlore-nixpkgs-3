From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe fails trying to access /lib/modules
Date: Tue, 14 Aug 2018 20:07:35 +0000
Message-ID: <44976.c412998920@nixpkgs.nixlore.dev>
In-Reply-To: <44976@nixpkgs.nixlore.dev>
References: <44976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44976#issuecomment-412998920
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #5492 is a red herring here, because ever since 131fca0a85c6a2f7912061f8f3e57f582fb94f38 and 2abe917f18728d964a52b475edb44d053ab1b4a4 the `MODULE_DIR` mechanism has been removed and replaced with the much more elegant solution of patching kmod itself to search the correct directories (which include BOTH NixOS locations and non-NixOS locations).
