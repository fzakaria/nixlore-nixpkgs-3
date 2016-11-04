From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mezzanine: fixes #19989
Date: Fri, 04 Nov 2016 13:54:09 +0000
Message-ID: <20152.c258436947@nixpkgs.nixlore.dev>
In-Reply-To: <20152@nixpkgs.nixlore.dev>
References: <20152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20152#issuecomment-258436947
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even so, I am not so fond of having this. What you easily get now is that you include this package, and then another package that also depends on django, and suddenly you have two versions of django in your closure...oops!

Instead, the _user_ should override the package set and select the correct Django.
