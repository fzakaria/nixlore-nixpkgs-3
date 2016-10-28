From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gringo fails to build in master
Date: Fri, 28 Oct 2016 17:38:07 +0000
Message-ID: <19950.c256982013@nixpkgs.nixlore.dev>
In-Reply-To: <19950@nixpkgs.nixlore.dev>
References: <19950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19950#issuecomment-256982013
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After undoing the commit the build of `gringo` is successful again, so it definitely seems `scons` related. None of the other packages that use `scons` fails building though. 

The documented method to install was how it was before, although nowadays all Python packages are build as a wheel and then installed. Somehow something is different there. I did remove two options in that commit, one which was a compiler optimization. When I do pass those, the error still occurs. 

If the patch makes it build again, I suggest using it and reporting it upstream.
