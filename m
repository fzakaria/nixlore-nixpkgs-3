From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MAR1D: init at 0.2.0
Date: Thu, 10 Nov 2016 22:03:59 +0000
Message-ID: <20317.c259821040@nixpkgs.nixlore.dev>
In-Reply-To: <20317@nixpkgs.nixlore.dev>
References: <20317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20317#issuecomment-259821040
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with using the default cmake build scripts is that I don't have a CMakeLists.txt file in the main source directory, only in the src/ subdirectory. So to build you have to call cmake on that directory. I've only referenced $out from the final product, which my understanding is will necessarily be there. If I copy the binary itself it won't know where to look for application resources.
