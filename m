From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atom: broken dependencies with nixpkgs-master
Date: Thu, 14 Apr 2016 13:55:16 +0000
Message-ID: <14660.c209954524@nixpkgs.nixlore.dev>
In-Reply-To: <14660@nixpkgs.nixlore.dev>
References: <14660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14660#issuecomment-209954524
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think that this use case is just invalid unless it's not used for `LD_LIBRARY_PATH` or `patchelf` but for something else which takes only one path. `makeLibraryPath` should also skip the cost of creating this environment altogether.
