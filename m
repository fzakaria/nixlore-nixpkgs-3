From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake does not build libraries with fully-specified install name (Darwin)
Date: Mon, 30 Mar 2015 18:01:51 +0000
Message-ID: <6821.c87774589@nixpkgs.nixlore.dev>
In-Reply-To: <6821@nixpkgs.nixlore.dev>
References: <6821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6821#issuecomment-87774589
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley I have also tried that solution, and I think I remember it also
working. However, to be honest, I don't know exactly what all those cmake
commands are doing, so for my PR (#6947) I went with the simpler (and
seemingly sufficient) solution of setting the CMAKE_INSTALL_NAME_DIR
variable. If you believe there's a good reason to go with the full RPATH
solution, let me know and I can kick off a rebuild to verify that it works.

On Mon, Mar 30, 2015 at 1:19 PM, John Wiegley notifications@github.com
wrote:

> @giogadi https://github.com/giogadi Can you please verify if this helps:
> 
> http://www.cmake.org/Wiki/CMake_RPATH_handling#Always_full_RPATH
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6821#issuecomment-87757766.
