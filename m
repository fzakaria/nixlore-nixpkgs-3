From: "antonsmetanin" <antonsmetanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity-editor from unity3d cannot find libnss3.so
Date: Sat, 13 Jun 2020 17:57:48 +0000
Message-ID: <86639.c643656869@nixpkgs.nixlore.dev>
In-Reply-To: <86639@nixpkgs.nixlore.dev>
References: <86639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86639#issuecomment-643656869
X-GitHub-Login: antonsmetanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem.
After researching it for a while I found that libnss3.so seems to be a dependency of libcef.so. Even though the Unity executable has the correct path to libnss3.so in its RUNPATH, libcef.so only has $ORIGIN in its RPATH. I guess this is why it's looking for libnss3.so in the same directory the executable is located in.
