From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Mon, 10 Dec 2018 02:12:30 +0000
Message-ID: <51731.rc240069096@nixpkgs.nixlore.dev>
In-Reply-To: <51731.rc240030910@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.rc240030910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240069096
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "robotframework";
> +    repo = "SeleniumLibrary";
> +    rev = "v${version}";
> +    sha256 = "106dl0qgf52wqk1xn4ghj7n2fjhaq0fh2wlnqn29aczbv5q581y3";
> +  };
> +
> +  propagatedBuildInputs = [ robotframework selenium ];
> +  checkInputs = [ mockito robotstatuschecker approvaltests ];

I think it will depend whether if the approval reporter is available (e.g. non-sandboxed builds), otherwise it will just throw an `ApprovalException` exception
