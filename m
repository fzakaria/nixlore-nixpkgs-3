From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add EventStore package
Date: Fri, 08 May 2015 16:28:38 +0000
Message-ID: <7752.c100287104@nixpkgs.nixlore.dev>
In-Reply-To: <7752@nixpkgs.nixlore.dev>
References: <7752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7752#issuecomment-100287104
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing versions to the build is a bad way to handle this. It would be better to refactor v8 to use a generic build, or have a seperate build for each version.  Doing it the way you set it up, if some one makes changes to the v8 build it makes it hard to tell what arbitrary versions are being passed to the build, other than the version defined in the build itself making it very easy to break builds without knowing that you did.
