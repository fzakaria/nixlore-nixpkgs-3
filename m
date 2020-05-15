From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.bleak: init at 0.6.2
Date: Fri, 15 May 2020 20:21:51 +0000
Message-ID: <87886.rc426028684@nixpkgs.nixlore.dev>
In-Reply-To: <87886.rc425927707@nixpkgs.nixlore.dev>
References: <87886@nixpkgs.nixlore.dev> <87886.rc425927707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87886#discussion_r426028684
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txdbus/default.nix b/pkgs/development/python-modules/txdbus/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0z41n1ikpdvk0nm8dbyh6g9bg781q4j6hg2b09b5k4wdqm17zxbg";
> +  };
> +
> +  propagatedBuildInputs = [ six twisted ];

Thanks a lot for your feedback.

Unfortunately the tests in the git repository are failing. So I have implemented your second suggestion. Furthermore, I tested the library successfully - both in `bleak` and a small own testing program.
