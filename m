From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: fix cmake cleanup on darwin
Date: Sat, 04 Nov 2017 17:20:58 +0000
Message-ID: <31213.c341914334@nixpkgs.nixlore.dev>
In-Reply-To: <31213@nixpkgs.nixlore.dev>
References: <31213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31213#issuecomment-341914334
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With respect to `pcl`: not directly. As I understand it, qt4 on Darwin is in some sort of deprecated/unmaintained state (I am referring to upstream; we could try to keep it building). I recently changed our `pcl` package to use qt5, but that change is not in the 17.09 release. I may also have done some work on `vtk` (through which `pcl` depends on `qt`) to get to this point, and I am not sure how much of that is in 17.09.

If you are asking about qt5 in 17.09, I’d not seen this particular issue before. The change in this PR seems like an absolute improvement. I feel like backporting the change would be good, but maybe that’s naïve on my part.
