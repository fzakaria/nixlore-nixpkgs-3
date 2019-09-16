From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: springboot run with Invalid value for MonthOfYear[jarsigner error]
Date: Mon, 16 Sep 2019 21:04:52 +0000
Message-ID: <44304.c531957832@nixpkgs.nixlore.dev>
In-Reply-To: <44304@nixpkgs.nixlore.dev>
References: <44304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44304#issuecomment-531957832
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also building a Spring project, using gradle2nix, and hit this issue.  Simply rebuilding the index on the JAR makes it able to run for me:

    postBuild = "${jdk}/bin/jar i build/libs/foo.jar";
